--聖鳥クレイン
--Sacred Crane (Pre-Errata)
--GOAT text: "the controller of this card draws 1 card". The player who controls this card when the effect
--resolves draws (e.g. if the opponent takes control with "Enemy Controller" in response, the opponent draws).
--If it is no longer on the field, the player who controlled it last draws.
local s,id=GetID()
function s.initial_effect(c)
	--draw
	local e1=Effect.CreateEffect(c)
	e1:SetDescription(aux.Stringid(id,0))
	e1:SetCategory(CATEGORY_DRAW)
	e1:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_F)
	e1:SetCode(EVENT_SPSUMMON_SUCCESS)
	e1:SetTarget(s.target)
	e1:SetOperation(s.operation)
	c:RegisterEffect(e1)
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
	if chk==0 then return true end
	Duel.SetOperationInfo(0,CATEGORY_DRAW,nil,0,tp,1)
end
function s.operation(e,tp,eg,ep,ev,re,r,rp)
	local c=e:GetHandler()
	local p=c:IsLocation(LOCATION_MZONE) and c:GetControler() or c:GetPreviousControler()
	Duel.Draw(p,1,REASON_EFFECT)
end
