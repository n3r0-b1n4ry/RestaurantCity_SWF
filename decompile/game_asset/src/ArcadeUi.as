package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2650")]
   public dynamic class ArcadeUi extends MovieClip
   {
      
      public var tf_quit:TextField;
      
      public var mc_quit:ArcadeQuitButton;
      
      public var tf_score:TextField;
      
      public var tf_share:TextField;
      
      public var mc_share:ArcadeShareButton;
      
      public function ArcadeUi()
      {
         super();
      }
   }
}

