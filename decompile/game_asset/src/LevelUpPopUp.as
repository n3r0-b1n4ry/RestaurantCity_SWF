package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2354")]
   public dynamic class LevelUpPopUp extends MovieClip
   {
      
      public var mc_next:ButtonNext;
      
      public var tf_cashBonus:TextField;
      
      public var tf_title:TextField;
      
      public var mc_icon:LevelUpIcons;
      
      public var mc_skip:ButtonSkip;
      
      public var tf_sharenews:TextField;
      
      public var tf_amount:TextField;
      
      public var tf_text:TextField;
      
      public var mc_share:ButtonShare;
      
      public function LevelUpPopUp()
      {
         super();
         addFrameScript(39,frame40);
      }
      
      internal function frame40() : *
      {
         stop();
      }
   }
}

