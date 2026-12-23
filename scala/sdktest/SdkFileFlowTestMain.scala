// The file flows of every entity that has one, and the content rule.
// Run: scala-cli run . --main-class SdkFileFlowTestMain

object SdkFileFlowTestMain {

  def main(args: Array[String]): Unit = {
    val rep = new SdkTestReport()
    FileContentTest.run(rep)

    rep.finish("FILE")
  }
}
