package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1841")]
   public dynamic class GenericTextBoxAnim extends MovieClip
   {
      
      public var mc_content:GenericTextBox;
      
      public function GenericTextBoxAnim()
      {
         super();
         addFrameScript(8,frame9);
      }
      
      internal function frame9() : *
      {
         stop();
      }
   }
}

