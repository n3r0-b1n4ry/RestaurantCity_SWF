package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1779")]
   public dynamic class SaveTextBoxAnim extends MovieClip
   {
      
      public var mc_content:SaveTextBox;
      
      public function SaveTextBoxAnim()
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

