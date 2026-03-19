package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1040")]
   public dynamic class RoomUi extends MovieClip
   {
      
      public var buttonChangeMenu:MovieClip;
      
      public var mc_zoom:ZoomPanel;
      
      public var buttonMarket:ButtonIngredientShop;
      
      public var buttonAvatar:MovieClip;
      
      public var buttonPhoto:ButtonPhoto;
      
      public var mc_gift:ButtonIngredientGift;
      
      public var buttonDecorate:ButtonRedecorate;
      
      public var buttonAward:AchievementButton;
      
      public var buttonMessage:ButtonMessages;
      
      public var buttonHireFriends:ButtonHireFriends;
      
      public var mc_stars:MovieClip;
      
      public var mc_demandIcon:PopularityUiIcon;
      
      public var mc_level:HouseLevel;
      
      public var mc_levelIcon:MovieClip;
      
      public var buttonMusicPlayer:ButtonMusicPlayer;
      
      public var buttonStreet:ButtonFriendsStreet;
      
      public var tf_demand:TextField;
      
      public function RoomUi()
      {
         super();
      }
   }
}

