require "minitest/autorun"
require "open3"
require "tempfile"

class AffiliateCompassNodeValidatorUrlTests < Minitest::Test
  SCRIPT = File.expand_path("../scripts/validate_spider_web_node.rb", __dir__)

  def manifest(control_plane)
    <<~YAML
      schema_version: "1.0.0"
      node_id: "TRTT-VOYAGE/example"
      owner: "TRTT-VOYAGE"
      human_owner: "ABU TAHER"
      visibility: "public"
      spider_web:
        role: "repository-spoke"
        control_plane: "#{control_plane}"
        fleet_registry_pr: 1
        discovery_status: "VERIFIED"
        node_manifest_status: "PROPOSED"
        technical_edge_status: "NOT_RUNTIME_TESTED"
      operating_contract:
        append_only: true
        deletion_zero: true
        owner_review_required: true
        no_credential_exchange: true
        no_runtime_activation: true
        preserve_repository_ownership_and_release_process: true
      validation:
        metadata_source: "test fixture"
        workflow_status: "PENDING"
        integration_status: "NOT_TESTED"
    YAML
  end

  def run_validator(url)
    Tempfile.create(["node", ".yml"]) do |file|
      file.write(manifest(url))
      file.flush
      Open3.capture3("ruby", SCRIPT, file.path)
    end
  end

  def test_accepts_https_url_with_host
    _stdout, _stderr, status = run_validator("https://example.org/control")
    assert status.success?
  end

  def test_rejects_https_prefix_without_host
    _stdout, stderr, status = run_validator("https://")
    refute status.success?
    assert_includes stderr, "valid HTTPS URL"
  end

  def test_rejects_embedded_credentials
    _stdout, stderr, status = run_validator("https://user:pass@example.org/control")
    refute status.success?
    assert_includes stderr, "embedded credentials"
  end
end
