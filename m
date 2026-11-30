Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796030406;
	b=PkgARbec+A1GHhw+O+df44k+XxVXfyvhgtsX3oqu5S/m9KCHGPsPWtQyL9DCdQbYGHyN
	 sMMKGFc/e1z96rnyzjl1yckvLVX2c6nS7O4BBZv/jbv+ZvomUT8A89Jo5svaS6kKyCP3m
	 rohN1ywtq8+PqW6T2ceZyHE+SzjFHBIZWpuBrKhsCz75vvVhyOu5W/n4Up2qOGZbkL2FZ
	 7NiT3M1o3iLTxp0TKPRn6wK+QSjcIPUYw0g50hv2MNr/USQRQuekcJm9RRNvVNVVFz2jz
	 0NawMhAxwFAQ4f69Y6dEhtfNklzbW/qV/g/GutEhVvGk8am9yQY+t986zi32XyC195Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IrP1GHjOnpCInSljoBvTivypZJ7IvL13FW+ryBJrqoA=;
	b=UH/tOlCE/D7m7GTR97wJjuw2ePB3xDKBT/brdwVJEMpgFVnLuIva0U4zcUNsn/Ltnq5l
	 GX1MRpgwkKh61jj7fWZXLPYfcSrquqi/HmGjGF5zb7ALSo0xLEkYJPkoBZIaxYgJPbEJU
	 SueIt442fye8Wc79u6VdH8XWbnXXG1qLVPqusQTCgkIlR0UmEyPNtuLThnm7YJCHdhNtH
	 hgX9Ofbdbj3oINUdn2iDqTr6wUux8Uj4g7OHnkt74sECoV5PNb+d/tTA2b3iDKZ/ZQpOt
	 du5XsIKWVCscdG7jMPoXz27siuGYU+4yO6TlCXOa4aWr0JS1ruGVl87mY9zf50yHPog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=jHzeRNZe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C43606A32E
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3C43606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=jHzeRNZe
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4d5e645d1so60906807b3.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:20:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796030405; cv=none;
        d=google.com; s=arc-20260327;
        b=h7d2k/fZ1GcpHHyvPjsbSWPZJpzY+0cedP+6K0yMRpYiiRVsirCR+aV1OoMDIsNayb
         OudC1hsUpJa4lzsy8L+yL1F9BvsWZWzGwYMuQvJL9Rp/pW7rkcv0nODyh66ho7jyS5Ia
         zJjeAJpU6YhvdwZF/POqjwax88gHY7qcUCicKoBbN19b8LFCe7PxktdJvOfr8yuc81ho
         na31JaE9cg5KhKG7jUUq38TZnreg9zUgkhyVGiQirqqamgXAtCA7Hi7sRn5m94+cLjtM
         ySTQH9frVnHn0fhMB1f0hZFmxJUSE3A0Doc5FZtTABzkgtGB+svXzjuTpGxGG2VLm+rI
         8a6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IrP1GHjOnpCInSljoBvTivypZJ7IvL13FW+ryBJrqoA=;
        fh=S6+uaa2iLLrZlRbLNRKRQQx8lyAXbKuzqW8IWIDKV58=;
        b=bk1wd/aU0pBeyDcHHR+qKRQuQg4jYmsvqVSSNRbHZDcV70a27BkjusKl+Sj7lwbRsi
         m/vVH1qyxVejn0B0tA3a/jOSOI8Lmaq0R1vuvllp+T8sBjskoLPNvWcw557uqDpPwuD/
         U+BoeqtsMVIDwFZpM8X4lRPnIW/z/LbpsE32oyCTfEpSRnqR7FUF14gdRzYyhpeLLGlI
         tRcuaVmcYgUoX0Bjr7go7yt1DjIyw59Q3E0Xmgk9oUk6U+HRqsgzi2sjNRt853fMeo3z
         ZAaGKzQlejAd/ueh+7hiqf2htNAU2Yzj9tAdFP2oAOV7NosLjz005qtH/rakKR2lk822
         r7mA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796030405; x=1796635205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IrP1GHjOnpCInSljoBvTivypZJ7IvL13FW+ryBJrqoA=;
        b=jHzeRNZeLnmdWRYWBSZlsfjPhU31s4szVTE20aW08kAUTHoseZFApuR7A2UYOAuofZ
         LZczZOuw8KBRU3LS1CSMmiC9dSxMzn3C/gjNOy0tlqsvn/Sz6CDQl0V7k85VdMkHvEZb
         O4JzistFKv20CfKAa4ilh9baAykplTZNX0T78=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030405; x=1796635205;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IrP1GHjOnpCInSljoBvTivypZJ7IvL13FW+ryBJrqoA=;
        b=MawwSrqMa7e9UZeEJLdz1IU21Znqir/M3ElaGDE1tIDu4WtCe3ECOi9NwsjG0vdQ3F
         wyib3L+33YUPf8WIV6JimFdIHW2ndeZC7y8xX7v+7CwRq1oAH4SbXE9QaOnlqxvHarUk
         BgAbJb4yBh91CkfUYBvYybEvx5I7BtvGiupjr0pbnWnRQGlW3KL6Vm15eiSQ6keoEobC
         YwBOUyWCRpMw/KzhbWg0UES50cbQPKwfYB5FnYSvDy1Nymih1lb3Nd2dw8HaowZraxiE
         RFRisiAnCYhWqG0440yC0UgMwKG8QwWl0cYUkbsHq6E/5qvpvW4xYmqM0sVTH+1G29RK
         otcg==
X-Forwarded-Encrypted: i=1; AL+hErG8gJwgQSe3vm6LwIrHCkZMz6btEXXuETnxm9kylYpR1s4tK0GBW0wDYu+lVBVuwzUBTMJbGGAzghUB@vger.kernel.org
X-Gm-Message-State: APuU4Z/63b9O/6Ysnm/uEssM1ezvXAKUqdazi1rY+o3/TOdXqdrzBCI0
	VnJOtQfWRB/CZkmMLewA2dEYNJE0NrAaPiedrImsXGrrvacKqoa3JCChnPG04SmgHmWOl140R+a
	BRMa7cDTlt16s4cq01QgXcjY0qs5VwtPzuldqgxfm
X-Gm-Gg: AZFdTZc4g0NIHoXNw2+k1jJWJWQGDSF2+UUrK6mKvBk9Cprtnajc8A5gDhtp9GqkHov
	Ivqbgaqi2R4qxjl+jOHpvIOMxE10yjasDWBbTA2OoXk9li7xWI3khtFo3SaLO8iDKG/0GlHR9tn
	vFB3l0k6RqxHTXDQ2v0GlIKCzohq/lu0sVgazbMOaMZ1jE63r/ythoLUSYKOOdNvuzp6W3n1Hz5
	vQ55EtLSF93zm25aodkBJdILWqYz1nq6gKbZtb5tKuQ5WyqF6UnHXZk2khlvK8XrnK6eyQ915AT
	GHgfh5DPRMi/vIElGCPYUFp2G6JuSCEa7F8zHwxX8RsuMl8OZCs8pWancC+NQaWu7Roh6viX4GU
	OTWnDHIvPseNhfB02IEO/Aj+tBKtvv6LiBM3P6F6a0+JGSBg2TY+w2PBz4Hdus4TiLdc=
X-Received: by 2002:a05:690c:6b13:b0:8b4:fae5:191 with SMTP id
 00721157ae682-8b5204f1269mr117346607b3.56.1796030404848; Mon, 30 Nov 2026
 01:20:04 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119035113.4046607-1-wenst@chromium.org>
In-Reply-To: <20261119035113.4046607-1-wenst@chromium.org>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Mon, 30 Nov 2026 17:19:53 +0800
X-Gm-Features: Aa3M54qRFszc3NOm6sKoeevfYgJQchZcsvoOb-1Z7Fr4FYxXMRtceJwUAtrc4vE
Message-ID: <CAGXv+5Ev6fRMzYLwUULT__jih5kMDmn7yndj26PODyZo826s3Q@mail.gmail.com>
Subject: Re: [PATCH v2] arm64: dts: mediatek: mt8173-elm: Clean up unused
 MT6397 regulators
To: Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Thu, Nov 19, 2026 at 11:51=E2=80=AFAM Chen-Yu Tsai <wenst@chromium.org> =
wrote:
>
> Several MT6397 (MT6391) PMIC regulator nodes in mt8173-elm.dtsi are
> not actually used on either Elm or Hana according to the board
> schematics. They may have been copied from the EVB dts.
>
> - buck_vgpu: Output pins are unconnected; GPU power is supplied by an
>   external DA9212 buck regulator instead.
> - ldo_va28: Only connected to a decoupling capacitor for the PMIC's
>   internal audio codec and fuel gauge ADC blocks, both of which are
>   unused as both boards use an external ALC5650 codec and EC-managed
>   smart battery.
> - ldo_vgp4: Only routed to a test point on Elm and an unpopulated
>   resistor on Hana.
> - ldo_vibr: Output pins are unconnected.
>
> Keep these regulator nodes in place so that the regulator core still
> considers them constrained and can disable any unused rails left on at
> power-up (such as ldo_va28), but drop all their properties and unused
> labels. This is meant to preserve prior behavior.
>
> Checking the regulator nodes against the schematics, drafting the change
> and reviewing it were done by an agent. Manually tested on a Hana
> (Telesu) device.
>
> Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collab=
ora.com>
> Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> ---
> Changes since v1:
> - Rebased (so "arm64: dts: mediatek: mt8173-elm-hana: Unmark trackpad
>   supply as always-on" is not applied)

A reminder to take this patch so it lands with the other cleanups already
merged.

>  arch/arm64/boot/dts/mediatek/mt8173-elm.dtsi | 26 ++++++--------------
>  1 file changed, 8 insertions(+), 18 deletions(-)
>
> diff --git a/arch/arm64/boot/dts/mediatek/mt8173-elm.dtsi b/arch/arm64/bo=
ot/dts/mediatek/mt8173-elm.dtsi
> index 1b8f1b6fd788..ac5e9e387294 100644
> --- a/arch/arm64/boot/dts/mediatek/mt8173-elm.dtsi
> +++ b/arch/arm64/boot/dts/mediatek/mt8173-elm.dtsi
> @@ -988,12 +988,8 @@ mt6397_vcore_reg: buck_vcore {
>                                 regulator-always-on;
>                         };
>
> -                       mt6397_vgpu_reg: buck_vgpu {
> -                               regulator-name =3D "vgpu";
> -                               regulator-min-microvolt =3D < 700000>;
> -                               regulator-max-microvolt =3D <1350000>;
> -                               regulator-ramp-delay =3D <12500>;
> -                               regulator-enable-ramp-delay =3D <115>;
> +                       buck_vgpu {
> +                               /* unused */
>                         };
>
>                         mt6397_vdrm_reg: buck_vdrm {
> @@ -1017,8 +1013,8 @@ mt6397_vtcxo_reg: ldo_vtcxo {
>                                 regulator-always-on;
>                         };
>
> -                       mt6397_va28_reg: ldo_va28 {
> -                               regulator-name =3D "va28";
> +                       ldo_va28 {
> +                               /* unused */
>                         };
>
>                         mt6397_vcama_reg: ldo_vcama {
> @@ -1079,11 +1075,8 @@ mt6397_vgp3_reg: ldo_vgp3 {
>                                 regulator-enable-ramp-delay =3D <218>;
>                         };
>
> -                       mt6397_vgp4_reg: ldo_vgp4 {
> -                               regulator-name =3D "vgp4";
> -                               regulator-min-microvolt =3D <1200000>;
> -                               regulator-max-microvolt =3D <3300000>;
> -                               regulator-enable-ramp-delay =3D <218>;
> +                       ldo_vgp4 {
> +                               /* unused */
>                         };
>
>                         mt6397_vgp5_reg: ldo_vgp5 {
> @@ -1101,11 +1094,8 @@ mt6397_vgp6_reg: ldo_vgp6 {
>                                 regulator-always-on;
>                         };
>
> -                       mt6397_vibr_reg: ldo_vibr {
> -                               regulator-name =3D "vibr";
> -                               regulator-min-microvolt =3D <1300000>;
> -                               regulator-max-microvolt =3D <3300000>;
> -                               regulator-enable-ramp-delay =3D <218>;
> +                       ldo_vibr {
> +                               /* unused */
>                         };
>                 };
>
> --
> 2.56.1.708.g77570a6a1d-goog
>
