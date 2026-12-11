Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986378;
	b=I+Gm4FxTu2OF2G2qEsgdkfXd4D5BjaT+QXH3whM0MGZHm+gb9o2TM6o0HXugHN+gcu4I
	 d34Z9/excu7sAsviF2g84chHHCweq5buaZQkd7ODeGCnMn5Tz4dLU3tRJ4G967vuMmNNX
	 MrYdrRNHWM0FaQoKTY3IYrRR/CEEc4zAaK3oVBeyuKhzJhK4TunjHTcTeapkonJluknk9
	 diQ0kk1pFFLKUsA67lcO8SSb8s4rxFvxSqYw+r6dLs99OrGa8CNQci8mhY3Af2fYQ8NXv
	 hQCHQsERkeBZ2c9gM/dzrBupACO9goc4WetMMSDTOjEbkHGvrz7HFqK4dhy9Ik8zNZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986378;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=GSORCd7MaTXGT5nk+aykLf0Lv2RQYPdVgdKUIHxSx/o=;
	b=N8e83TMxJIELBmNZlYnwCcyzy3eLtvQcHwxcevwI08aNHe34zIzgf9dN7V1zQdHL43PA
	 sBf9WF/YfmuEXl6a4xNmmMsz8h3/P237srCZFRFuM0H/aeDanYfQft/kJ0kbm2znycSlt
	 7KcpKbUvmPKR2QgOmMHmrUVspMjLfYfOfimtNWXUCcf+G9Cfq3GSbTDIwL4MqwcYCIu/e
	 4Exc7zMw7MoLuMposCe5AgQQXuZVXztzqOAf+aHWkXcG0fewx1FpyY/rrS6tVKoREfUL8
	 YUC+qKmSwzuM+e0ka3NBfX6DMHAsiyn4Ab8Y8sX2Ig+XFp0Mdt7TL+wfbkpCKoO+4zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stek29.rocks;
	spf=pass smtp.mailfrom=stek29.rocks;
	dkim=pass header.d=stek29.rocks header.i=@stek29.rocks header.a=rsa-sha256 header.s=fm3 header.b=Bcvk+F01;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xud+6+So;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407B2606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 407B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=stek29.rocks
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stek29.rocks
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stek29.rocks header.i=@stek29.rocks header.a=rsa-sha256 header.s=fm3 header.b=Bcvk+F01;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xud+6+So
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 6906BEC036A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:52:57 -0500 (EST)
Received: from phl-imap-18 ([10.202.2.89])
  by phl-compute-06.internal (MEProxy); Fri, 11 Dec 2026 05:52:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stek29.rocks; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796986376;
	 x=1797072776; bh=GSORCd7MaTXGT5nk+aykLf0Lv2RQYPdVgdKUIHxSx/o=; b=
	Bcvk+F01U/JAZjxxXIcHc3t6FhJzwhIKKsCgC403QWEeImp0brfn0Ao40BJ4EGyz
	LS1cwRPb1USLKsJWybo3pPUCzmRREBVoH27L3vT5Swi1IXH6C7fvVSvh5gtpvO/j
	x4i9HqsvlGC0J6pqeE6F2tN8vTfLjjjfW04A1DwdyKgD0gu+djhOdWrrc/kbmuym
	VUWvNpR3m+BykgMTQUwsPaV2oYO6WNPANIEv3eFlaIpgODKtECseDtsZcSYctmRv
	gXYFtCJJI+WLWr3+53ZiBHoyZl09dag1S+pL4NeSONjK828qOtOiI8YUMU697V1W
	kFI8A4S/dd5Eolv5c2CM6A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796986376; x=
	1797072776; bh=GSORCd7MaTXGT5nk+aykLf0Lv2RQYPdVgdKUIHxSx/o=; b=x
	ud+6+SokSjHOqOvW4oEpbtQcLTWljkpaB2s8CdFyjOqA8S8KRhYeSUglpA/TXiim
	seEhihGvW6VFafd7npvbFbKsROYAm6V+1q1BwhWx6fj9hytvBnAIz30Ym+H363iX
	CRojLzpmBNfaOEErYoyRHux/xtTJk7Z7WFAu2x+ExFmY/HXw7Uk6cB8pXiRTJdGZ
	zn9VFiShyeyHOCmYa90ckellBLkqIbbKwexYb5pLcCfKn1MAedHIJlTZNllyaJ4U
	IZlZtAsBRMyv0sMDxbHoaPDOBZ054BuP4bUuqzLcH0RKz1/LjR4fcBc0D5Q8Op0S
	EYPRJgr4Mnlhgl1/fJBcg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=stek29.rocks a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796986376; d=stek29.rocks;
	mf=PGltc2VsZmlzaEBzdGVrMjkucm9ja3M+;
	rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:BSgCGp0hvG8fKnj8343+qF4s+TEc35mDbqxIrFAZSK2JpVq
	zYq3Pd5Tn0Wj+Btboc2DN+itSOsjHIT2PQndpOQNiJyH4gWjwJa+fHrFi+TM0lhW
	rb6HU3WnbRxJkwfObll20wyvq7Sras4YYctVgWn9ILcpphvk78NLWNAS2wFhnFvU
	cVIc7pon4tsFPrb15QyqUV3IHk9eeO+x/Hvxdk/wvYleU65cpBBb3sKhaoJn6jQq
	GQDMM5O3X9dL0xsax+nPYtPBnGHdMZhnPAXQhnaOOti0H2EuGZbht9x/J+x/an0c
	gY7fvrh+xO31n2Ag42eaJsem3N+uPfxwiIsukBQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:70kVC7wlQYy7Pqo73KoEWAdCkgEeVDD59OrtFahGz+E=:kHxfEamJ4+mtZG6EPecRk/o8WmvrOpSGeZiqvouP8UY=;
X-ME-Sender: <xms:CNYba3B-QYm83bl5TZO-txSxEtAqX8nfW-2IqgHUPq9BzEGoyLRv9A>
    <xme:CNYba4VJStN3xs1jnKfGO0kIwJnX3HbjAgzSEbkLbAXQriQCFwQ9HuCdPfh3Qcvjz
    CHqOIva6u2SXJwiMj8ACQOn5RIY6svjsrfV-GWGhmDEXOWgdOqWjLgu>
X-ME-Proxy-Cause: dmFkZTEmgruhhD9FQ/AVXRj+iXxG0blNUJbqxJo0fop8F7T7oP9yQB2KciIJtj/iJpvjui
    EC7bx1niCSPaKs9belPxJHTsiGpNpwSUL5hoZRB7+2sSJWGTfbhbwVnncG6epx08pi5hnF
    wXfToypnw03bPNQyum+wHAg4Y1F+m7AIO8XXE1OD+g3pgNnF0Zwol4MLbWEkSv9BEZ4t/J
    5zupn49mgJaJOp/Z0iYF5OIpxkZ5l0BB3YJ06ye19/7sZWowghSZN+o8TIjCSIeQSzJMjR
    Xu0ubyRXymy2FAuYWGZ6JBeOF51ywKPrmwsdTj+jRZtwprPBUmTc+bDXz2Siiy4ah64UIn
    OtiPX6BsTd4m9aMvp1vXTbqHpGUTWRzsZ2fYyuTAkCKL0xqnpLkFYUIV6CRL9HyZW/dYuv
    6SIlhYDJq5hUrp7NwvUxVkj39PcXbBqi5QGrUtUn19Ne3w9/RbJ2GUTnemTnhef9wIrT5A
    qkJxGvBGP9fl5MYOpJUD8zEtEyt8g2jlXVuG6I7PvN8SqUeOG5hx7GAWYtP/PlwR5nBKYn
    5RJxJ+dTORWvCA5FGFK64+CnbVxfij8EKF1OUzSYCHvCSWJ+qlbx+fVOTf3lyeogfLwIUQ
    B5VohDsRQCOZIfMdOLxxn2h0D8NLuCFa4mMFC9D2TUoTPi75AjwLqK96F/hw
X-ME-Proxy: <xmx:CNYba2iktPwZZngL_S0e6AbwyKRZBPsteMHBNVZmiU7Hwjz3Awqkyw>
    <xmx:CNYbazlXSxwW-rCzva_Qbp7a31yigfYmS8EkUyFGwOgrGRPZ7WyvbQ>
    <xmx:CNYbayiSowby4wS_-QuwtBRLIfgkCsjPkhlrkFQ0fXl3bO0h_QJFjg>
    <xmx:CNYba2EsSmarU0YSYq6IL-hPzFdGM4iHcsRgXtyaytZ1FQDQxV1PAA>
    <xmx:CNYba7UIcaFm1M_8arqRRL11chkFxNIc5BkeFWAuJgfMrsNB3cE6Zl_q>
Feedback-ID: i1161465f:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id AF11D15C008C; Fri, 11 Dec 2026 05:52:56 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AVSb4xXoyI8-
Date: Fri, 11 Dec 2026 13:52:36 +0300
From: "Viktor Oreshkin" <imselfish@stek29.rocks>
To: "Joachim Eastwood" <joachim.eastwood@gmail.com>,
 "Heiko Stuebner" <heiko@sntech.de>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Alexey Charkov" <alchark@gmail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Message-Id: <b58743ea-b48e-455b-9768-9d6b2cd883e3@slotpi18m62>
In-Reply-To: <20261210-dw-hdmi-qp-bridge_attach-v4-0-f68ba87b630a@gmail.com>
References: <20261210-dw-hdmi-qp-bridge_attach-v4-0-f68ba87b630a@gmail.com>
Subject: Re: [PATCH v4 0/2] arm64: dts: rockchip: fix hdmi on rk3588-h96-max-v58
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Tested v4 on my H96 Max V58, on top of v7.3.8 (Armbian edge), in
place of my pull-up change.

So SCL had only your pull_none override, and SDA stays at the SoC default.
Removing the Schmitt trigger on SCL alone was enough for my board.

On my 4K monitor, EDID reads reliably, including across hotplug, and
both 3840x2160@60 and 2560x1440@144 work. HDMI audio (patch 2) still
works fine in both modes.

So, for both patches:

Tested-by: Viktor Oreshkin <imselfish@stek29.rocks>

Thanks!

On 2026-12-10T21:59:11+01:00, Joachim Eastwood via B4 Relay wrote:
> This patch series is an attempt to fix the broken HDMI out on the H96
> MAX V58 board. On this board the on-chip DDC controller doesn't manage
> to read the EDID with the default pinctrl settings on the scl pin. The
> root cause of this is not known.
>
> It was noted in the original submission of H96 MAX V58 [1] that HDMI was
> untested but was assumed to be working. This is not the case.
>
> Patch 1: Remove Schmitt trigger input on scl HDMI pins to make EDID read
>          work.
> Patch 2: Enable HDMI sound on the board.
>
> Tested on both an old Samsung TV and a more recent LG.
>
> Viktor Oreshkin: Could you please test the first patch on your side to
>                  confirm removing smt on scl works for you as well?
>
> Also note that there is no schematics for H96 MAX V58 so it's not
> possible to see where they screwed up the design. No other board in
> mainline require this type of workaround.
>
> Based on linux-rockchip v7.5-armsoc/dts64 branch.
>
> [1]: 
> https://lore.kernel.org/all/20250108-rk3588-h96-max-v58-v2-0-522301b905d6@gmail.com/
>
> Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> ---
> Changes in v4:
> - Use label override on scl pin (Heiko and Sashiko)
> - Turns out that pull-up is not what makes the DDC bus work. Just
>   removing Schmitt trigger input makes it possible to read the EDID.
>   There is obviously something wrong with the signal integrity on the
>   DDC bus on this board.
> - Link to v3: 
> https://patch.msgid.link/20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com
>
> Changes in v3:
> - Drop DRM patches since its possible to use dw-hdmi-qp internal i2c.
>   Thanks to Viktor Oreshkin for figuring out this.
> - Add patch to enable pull-ups on scl/sda.
> - Link to v2: 
> https://patch.msgid.link/20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com
>
> Changes in v2:
> - Select DRM_DISPLAY_CONNECTOR in Kconfig to prevent a possible eternal
>   probe defer (Sashiko).
> - Rebased on drm misc next
> - Link to v1: 
> https://patch.msgid.link/20261118-dw-hdmi-qp-bridge_attach-v1-0-e370920bc7f3@gmail.com
>
> ---
> Joachim Eastwood (2):
>       arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58
>       arm64: dts: rockchip: enable hdmi sound on rk3588-h96-max-v58
>
>  arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> ---
> base-commit: 3130811628a9e030116ea98c9802da48f3a0ba19
> change-id: 20261115-dw-hdmi-qp-bridge_attach-a3c943a4ac33
>
> Best regards,
> --  
> Joachim Eastwood <joachim.eastwood@gmail.com>
>
>
