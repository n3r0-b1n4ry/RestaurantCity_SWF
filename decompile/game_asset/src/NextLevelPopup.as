package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2342")]
   public dynamic class NextLevelPopup extends MovieClip
   {
      
      public var tf_points:TextField;
      
      public var tf_title:TextField;
      
      public var tf_nextUpgrade:TextField;
      
      public var mc_icon:LevelUpIcons;
      
      public var mc_tick:ButtonOk;
      
      public function NextLevelPopup()
      {
         super();
      }
   }
}

