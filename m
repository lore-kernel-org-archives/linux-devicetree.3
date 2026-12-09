Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826904;
	b=cNZpx0Wo6gSVD0OUUTldweBpSsVuN5sLIqVPYKuUwb2WacVLdFBDRqlA7H94G2PXcJA1
	 /hhtDeMEXPBpHR+lX90wgyOycdq882MIwgi3x7le+J9G0adQCvB7P4mdmYWuFIOAa7Sl8
	 QX4idF8PO/R7GiKEYz81lh02gW5ZCJmX7B4c3iIIfP+A8Oi6cqUfq3dc20r6dH1oQi+Iv
	 dfhPd92Bko9y+u7ZR+nth+foDD0Xm1e2Xn2v9KmkTV5H8e+Tecr852+PHE4PoMFpPoFnF
	 mZyJjOcRiatYGapJdxSL/DgHJEveg8YmZYL1CVAkclttlGc3qinSjwc0VkPKrDcqPMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826904;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=ndBJMfOw3nk1puV0BIgNHGANXtUY+sGLx4QJy4P3BHE=;
	b=kzP3Je2XnRE9ubkvXgEhk25APruETA3qnygh9WNP+Yq2oiOL66Y3wYr68wtRdrUrtcHL
	 dPdlPCcKlx0z9v8dd6nmWFkrVTgaiNk3NTuWjKhtJ88OCDRyIsaqOXXAA1ODhLFNwdtrt
	 Dci6J7wfgnFrXxAvoeRHEWSoT5j5TNHhjNBwM+An8zcFj9gM9WQqSst8/dkNSptrpnehQ
	 O9db4eRew7aOJLDAW1soWOJhtVf+zwH2Lu0TU5aLZ7yTiUsymPMPG2BdEOQye1ikWWcb5
	 v8xCK6It5h1SiNSGC7F2DiJBMgR0d2hZpDpTqH4JmC+sgGGbPl+W0LSvh2qDESZP1Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=czsjyhj1;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3336D606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3336D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=czsjyhj1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=ndBJMfOw3nk1puV0BIgNHGANXtUY+sGLx4QJy4P3BHE=; b=czsjyhj1sWPMvxvQiMabx37Ais
	JvH3zDBu3qA/cRhtlyeqq1k8243oKFNCuXNpXcFTx368su6gGhJugYYMUO92lO5XxA1DkRAS1SBhg
	OubO9grTzzUui3mD/L0bE9K/nS8WYVJpgiJpqpyN7x5rtYzJ1l2kW+qFAyI1axaOL9ksBUxXQhdMR
	sFXDP7eNbk+2kjM/n1n4JTru7U2S8LzY8EdVdTSp3TnQZ69QePMmbhKRucDlu8/fNblRiyJLJdDr7
	GJnVX5EbT2Onqh2Gwcy9+q7/zCoI5qusmqbPp2Qyt/0osbFoONgBY6xRQHy69UxS/uTNZBCJlHvQk
	Ybt7OIhg==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>,
 Viktor Oreshkin <imselfish@stek29.rocks>, joachim.eastwood@gmail.com
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org,
 Joachim Eastwood <joachim.eastwood@gmail.com>
Subject:
 Re: [PATCH v3 1/2] arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58
Date: Wed, 09 Dec 2026 15:34:56 +0100
Message-ID: <pog4hyl6QQitKUftOCKfUw@sntech.de>
In-Reply-To: <20261207-dw-hdmi-qp-bridge_attach-v3-1-088dda295def@gmail.com>
References:
 <20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com>
 <20261207-dw-hdmi-qp-bridge_attach-v3-1-088dda295def@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Montag, 7. Dezember 2026, 22:57:15 Mitteleurop=C3=A4ische Normalzeit sch=
rieb Joachim Eastwood via B4 Relay:
> From: Joachim Eastwood <joachim.eastwood@gmail.com>
>=20
> Fix HDMI EDID reading by enabling pull-ups on DDC SCL and SDA pins. With
> pull-ups enabled reading EDID works fine on two tested TVs. Exactly why
> this is necessary for this board is not known. But there must be some
> kinda design flaw.
>=20
> Fixes: b53864811b35 ("arm64: dts: rockchip: Add H96 Max V58 TV Box based =
on RK3588 SoC")
> Suggested-by: Viktor Oreshkin <imselfish@stek29.rocks>
> Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> ---
>  arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 8 ++++++++
>  1 file changed, 8 insertions(+)
>=20
> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch/a=
rm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> index e869f7ecf93ce..8833d04480da5 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> @@ -348,6 +348,14 @@ hdmi {
>  		hdmi0_tx_on_h: hdmi0-tx-on-h {
>  			rockchip,pins =3D <4 RK_PB1 RK_FUNC_GPIO &pcfg_pull_none>;
>  		};
> +
> +		hdmim0_tx0_scl: hdmim0-tx0-scl {
> +			rockchip,pins =3D <4 RK_PB7 5 &pcfg_pull_up_drv_level_5>;
> +		};
> +
> +		hdmim0_tx0_sda: hdmim0-tx0-sda {
> +			rockchip,pins =3D <4 RK_PC0 5 &pcfg_pull_up_drv_level_1>;
> +		};

hmm, not sure if that won't cause problems down the road. With this change,
the board has two definitions here and in rk3588-base-pinctrl.dtsi .

And if for whatever reason the node-name in the pinctrl.dtsi changes, all
hell breaks looks ;-) .

So I'd think the pinctrl override should do it via

&hdmim0_tx0_scl {
	rockchip,pins =3D <4 RK_PB7 5 &pcfg_pull_up_drv_level_5>;
};

&hdmim0_tx0_sda {
	rockchip,pins =3D <4 RK_PC0 5 &pcfg_pull_up_drv_level_1>;
};

to prevent any such conflicts.


Heiko


