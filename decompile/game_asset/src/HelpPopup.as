package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2140")]
   public dynamic class HelpPopup extends MovieClip
   {
      
      public var mc_content:Help;
      
      public function HelpPopup()
      {
         super();
         addFrameScript(7,frame8);
      }
      
      internal function frame8() : *
      {
         stop();
      }
   }
}

