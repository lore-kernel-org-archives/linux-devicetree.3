Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795949997;
	b=MC7f3U50DpoyhjFkLuExfBx8rnq8dPr69lfR3xnUZ0frpXtaLmjBz35EBifUs893HGFa
	 XWhEd/2tncaR2QlNAOBkzVFlQ/LXxrrOlYnuRWJCKuTktVL5j9qmbK7fA5MUM6dOeTV3t
	 adprJzg4qWV3VPlXDPP5+8vCJ4paAYpKOjv4GYxchPRxa7Cz++AhGo/lbxW7/HISJu+VO
	 P/phb8xaNw3mUpud3JQa6ZDjh6quHGb02taERN1bBjvEictdvOjqsXTnyGWamb2r+z92X
	 Dfj1VHVNtUJ1yJzX2HHeHqNt7MwKHIpYBB/6sF5PcMoOqBn5KPgueVSvdzSeSphPHHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795949997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=7DaiQJ8pXs3nuNyyOrva82NfWbLNrtYqJDZF0h2sn7c=;
	b=cvawuvic8tNWm6ZgThoSh0V6+DMB+7s4yH+/7shIUa3VXvR3tXa8J/f4zLi8MxZXDQPh
	 uxBDgyjTyh0d0EOKpgt1qScsOzD+IcinsOo80Yqtku8Q+m2WksFPsIFlOJM7OabPT2qNn
	 8TGWNzlnsypRVlpciGpl2rJWN1MKcGweEz2qxnYHCbukw1ZBm8AQBIjnzlOYPWyuIZoN6
	 3qDp5e57vLNdkUya9N2XkvzKDYxgdykqXt/TP2GjcLUmp5fowmr6le6Qov/crGDlPv4+K
	 coP6awtnnCkIjdyGyEuy7KCbC2o8L5ENZZLWE8rnHimfxytxpnUx7QIRZzDOCY6ajnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ME73REH+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C22A606A32C
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 10:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C22A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ME73REH+
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3ae22dcfdc3so79723721fa.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 02:59:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795949995; cv=none;
        d=google.com; s=arc-20260327;
        b=nPgFgivpS4eDFkEgL+wRuAaqcHtqoplJbCd1Zi3wXbYFT1BZZu1uRjKbIyhnTCmE70
         i2Qa0PgHbPjyExBPKdvL2EcRZz1uz+pQU/IQ+2NsBuwmfPAZ8fyvNKSAgaN1SBDd10vJ
         N/KYzHXMg1CDyI8UiYspgPSBZVVq/QPksN6DOVPh8Ne64Zkv++FGAZFIjGA7sq3btJoX
         zAN8K8yEt5+6psVpkxOl9ofNp1hmrtkGaoJ7Pl8drIEV23B3l0CgsP+aPPyj6vjPfF9k
         F5s9QMqZvw8n8Pvu4ONmG8sgm1wU4MxJnXUMnK9Enba6Zuq5tHy+EvVvE1/WYt/v42TR
         KeWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=7DaiQJ8pXs3nuNyyOrva82NfWbLNrtYqJDZF0h2sn7c=;
        fh=ZEMyn2r4a37oqug8uuX+1hMbtMMQ3/l7qUKa8svNa84=;
        b=WSFqC6RoV2Pz2hgcGlOOWe7TYyn/qpnY0WolodsTotFFxL1PClkgn1mWcEkCm/6nZg
         z0r32WeI+iUhUyRv85AWNIOmkMvLpA7vbWmdLcuG7kzif/iZ8ofZeYT7m1di5MOEg3Mq
         ORNkQgwERKDvRToFW2OKw9vfg8l7ttsRF7TseLCE9MdibBAzL46m9xRx6b9Chrq+rjog
         2nK36Ms31nj1H2iBMW5ds2H/vkxZWk2zE5teiq0Xwq0/usZ0pRPlcBxZatJeyxX5FMw9
         q354zrNddABN6JqRIciDCQJh13I3Bg8QTY+ScUgG8KSdrAAD2Fj/BBPphu88wwELY0c1
         SlKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795949995; x=1796554795; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:references:in-reply-to:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7DaiQJ8pXs3nuNyyOrva82NfWbLNrtYqJDZF0h2sn7c=;
        b=ME73REH+EF/cKzC3uvMRRnJfPvRRl79Qxslq/A9dLgMBNr/ZaSTgnndy9ScE2kdbSX
         oY+QQM4bi/SQMbhc/+8TdlBQ/3etP9A0kh8WXD3PiS5wWAl8HKrP1P3mMMX2gDmNsM6g
         NttjhLVJJL8lKF1mkvpOalsrZHPzudmDSVxBBHOZ2M1rwBK1kTryGjLM3jpn6cecbysH
         zdn8qnYy0RqYsgl1Oele2uyBAH6yDFSJVD2Fq7wzqD+M096bu9Dbiio1mZFv9CpwCGr3
         cv4yViN1o9RZRx4ofwRMHDHfNoI/D+PvLnnDlB506Fi/O32nBnqpV09l6I9kqgk7wVU0
         SkJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795949995; x=1796554795;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:references:in-reply-to:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7DaiQJ8pXs3nuNyyOrva82NfWbLNrtYqJDZF0h2sn7c=;
        b=Ys+acJ13rOoNuGJ5TYuYoNiUdkRf7CObl8oVVY+zB9ziKZ1osS1fQaREK86EWuSGSD
         gb1LRvRFol+UJcbHFK5nEKhDgn3ArKt2ir+fD9UygQYgLYLbQSmle3I72m4z/vcPZfJW
         zDsYgTH3op7xFfcuMzSVC/s+B2atWY9n6rZCNAoF09xxagjcuossVSmSrXEfdIIxk5ZB
         uQtFIhIfEZQd8/DleqlmeeQiwAPt8+72/X2z0vSopm4zUF2K6lIWzuPGKITNy15dd1kf
         5ZqUTEcKZmBiF+WzbavPo7PAk91Vx9WrdUfq4DUpALCOr85X8rMEPjozY3Tp65QQqGi+
         QtZA==
X-Forwarded-Encrypted: i=1; AL+hErFDvZLYPEBB/jPhtQ3AW37yHn152amZM7ieUhL+RceZkWrY0QgN9nhp6uUhx/2G8AwM1VdDfglkQC5H@vger.kernel.org
X-Gm-Message-State: APuU4Z8jzeYBNdYAtTtFIYiL3XZVg3sAiqx/8OyzSRzNivi1HBm8+yAP
	+Rs99bQWVNAf1lOUj/FxxjlSYSM8rj8QPh8nXhkMnfdizeB9UL5LGV9QVF4NNR74XC+HIQ3q0ki
	e8cVuZTnHetb8mF6SPAivCxFhR4Pc0tM=
X-Gm-Gg: AZFdTZd27KZ3eu0KElD1/Q1xr9WKhl4F33mruJBlDfjirxFnrl1sglFJ9p67aiWf2Nx
	86bES9rIq13IgqBO/IsJjaeZvyXrf4vRfppz0p2mEdz1KYDc4Zu3fgr+WfZl0Zpjk1n0tidrwb8
	8a95LNGgX4tinXGk+OMYyx31+1ATMP3vCS/ib6W66XkLbIsnIzJIUvdLxKX4DHqS/c2qb+Gpz3m
	VLyWoFWWm5YOhLJi1g21zziUmd6ijc+vb8kFmjXQsMQfGF+2Bk8I1xu1seufKX53LsqOg6UY7so
	8NCuQpVf4R7DvTe9ngyD3i6w08N/N3Pw3XvtjePLa7DhOYjUz1VBaxwlTgzRNIG8ADbGuHQnWNn
	2jwYPsMk1zBL7hBDJVQAZX/Afs5jEfxf3bNw=
X-Received: by 2002:a05:6512:31c3:b0:5c1:465b:ebe3 with SMTP id
 2adb3069b0e04-5c1bc7be4b6mr9631224e87.13.1795949995044; Sun, 29 Nov 2026
 02:59:55 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 29 Nov 2026 10:59:54 +0000
In-Reply-To: <179591300298.3135.15100657932490371907@kernel.org>
References: <20261125-qcom-ipa-sc8180x-v1-2-48a889acbe6b@gmail.com> <179591300298.3135.15100657932490371907@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Sun, 29 Nov 2026 10:59:54 +0000
X-Gm-Features: Aa3M54oG2RKMvsnxEIuRNIWKlz17bZ5cGKx8ClcvlIF9t_Z9wy2WwQJAi41dG_Q
Message-ID: <CAPcTEm9e9fB+zR7YLMRk9JuAJU5aSzgq36Mpycu0D=Jx_TVBhw@mail.gmail.com>
Subject: Re: [PATCH net-next 2/3] net: ipa: add IPA v4.1 register definitions
To: netdev-bot+sashiko@kernel.org, robertijtsma@gmail.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, elder@kernel.org, linux-arm-msm@vger.kernel.org, 
	netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 12:43:22AM +0000, netdev-bot+sashiko@kernel.org wro=
te:
> - [Medium] The new IPA v4.1 table in drivers/net/ipa/reg/ipa_reg-v4.1.c
>   (line 182) puts IDLE_INDICATION_CFG at 0x00000220.
> - [Low] In drivers/net/ipa/reg/ipa_reg-v4.1.c, reg_ipa_tx_cfg_fmask
>   (lines 156-157) defines SSPND_PA_NO_START_STATE =3D BIT(18) and=E2=80=
=A6

Note that this review ran against v1, which was already superseded by v2:
https://lore.kernel.org/r/20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail=
.com

1. IDLE_INDICATION_CFG at 0x00000220 is intentional and matches the IPA v4.=
1
   hardware. In Qualcomm's downstream ipahal_reg.c, [IPA_HW_v3_5] defines
   IPA_IDLE_INDICATION_CFG at 0x00000220, which IPA_HW_v4_0 and IPA_HW_v4_1
   inherit unchanged; the register only moved to 0x00000240 starting in
   [IPA_HW_v4_2] (matching the historical version >=3D IPA_VERSION_4_2 chec=
k in
   upstream ipa_reg.h before the per-version register table split).

2. The remaining points from the v1 review on patches 2/3 and 3/3 (dropping
   the v4.2+ SSPND_PA_NO_* fields in reg_ipa_tx_cfg_fmask, matching
   AP_COMMAND_TX tre_count =3D 256 to event_count, dropping unused modem-ow=
ned
   endpoints, using symbolic resource enums and BIT(BCR_*) flags, and
   cleaning up the header/comments) are already addressed in v2.

Best regards,
Robert
