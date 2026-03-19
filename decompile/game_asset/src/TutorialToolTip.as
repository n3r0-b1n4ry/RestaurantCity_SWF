package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2227")]
   public dynamic class TutorialToolTip extends MovieClip
   {
      
      public var mc_content:TutorialToolTipAsset;
      
      public function TutorialToolTip()
      {
         super();
         addFrameScript(28,frame29);
      }
      
      internal function frame29() : *
      {
         gotoAndPlay("idle");
      }
   }
}

