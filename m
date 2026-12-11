Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008726;
	b=nQGGH6fBNErL9KBk2vDtjcWcxBIFrVDfyS6/A2ZjRNpTVKWwhdCLiuMP0+Hi2cHklRhi
	 au9Ia4g7esMgL8LkGaPeBda4GpSVpvnuoEFnLBwJZjzNrYeb8lTDNRpRoCgrF0rwXOOoV
	 k+5sedJrEcMlkLVBRc8QxhQbjGfMbY4012CHtWXnV0Ak+x7h4fac+ODTWrawGsqX7ASs1
	 aOrsb5nIENLxsOoYqoObhdn5JX7kH3DlUmdbahv9PNHZWw1A2TOlDJFzJqnkrflni44nj
	 7G74cPr6rXjr0UI8A3foOyGKp1G3Hb7gO6VaTfMZ1c93o2owHq0Yicir6Xf3qWZ+Mdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=Ebhk3a/O6CWPrmSrda3Qlt3jMDjcR/SNoAhFMpvf8VU=;
	b=uFqZmUwM874xHdbI66k3LAPoLmWhXR1p9l1n7EqKTq9js0HFhByQ/2/hNnKWZresds+B
	 pyyqKhfBkkKqx+PH3gT95mwyub4cR+TM/NYw0UJJTyZlNVt/3cqbdKRwaSF+uP64qwCvL
	 iqrp80BytomTZlX0KtFlLeu7tDHJ1ISKrX6Kh3lb/kWIbmRoMnb5tFriFmh9NED2c2dOR
	 5n7bMIyg0y4BlqXQhHfGaM/hQdgS5hihIQSaLPR0mPgKkcC0wpSLX9c56MY5YXLnSoEiT
	 FocjeBkmWPOvcBEuxmoUcc6TcTsmJEIJrOn3qRHsQXK/rWG/K1bc7XcL+/MHikEB/qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFyKu7FZ;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C41C606A68C
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 17:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C41C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFyKu7FZ
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-49412eb1474so666389f8f.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 09:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008724; x=1797613524; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ebhk3a/O6CWPrmSrda3Qlt3jMDjcR/SNoAhFMpvf8VU=;
        b=vFyKu7FZBxk1M+qnL6AXEzDdLVZ03RhcH8SV0M3owp4GoR3HJ/LEAmhxxmA9Mn1cco
         jdX+fKSfUCahyUwsIp/IuyAHwhTmLKKLARo2Sd6SVcrP23X7YKuBXt46A8ixk0cmn8gt
         mJ0FZgAu1zQOhhBLwCQ9CpfTPENN+8m8yuP47VkGcyZgVm9KOZTnBBOkzuHsjA5it3ur
         TGpISArUQCqjW7DKJQnLmBB16LszDDihplektgd9RM39MzFZ1pmqGnScvPOGXUnVIOa5
         EQyaP8PrUzMfe+Bis1nV2ap/jw+JoOFPb2KUUHxFTP2bhe6xsiAD2iC4Sa/lBTcC/Mx3
         1e4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008724; x=1797613524;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ebhk3a/O6CWPrmSrda3Qlt3jMDjcR/SNoAhFMpvf8VU=;
        b=tjL8SFBv9GW4pEh3heZXA/hmPye0hivlkXo2VclwcaT2hnJnzwp2JLMfbdsGvOeR2R
         b6FlHXBmKUZU+hSS/PLvumoFtOuCjIpnccjQhbq5Pxxnupb9giJQpbBzS6CtoTnCwEl4
         FbKONhvtrqkD6sDLHVN3iGm2qkvnceJTD2WF6tblx4qQpORmhYboM+ekVausvdXk6Hgv
         5A7PUZSdaJdD62FSrtUEcdBKjk+9jn+uqFZqxm0i+7SQLRsuYmreBwDQNLY+CLdu4UPU
         QPrqAS5/jF+/7IVKKcyRdy9ro8qqPj7JeXSkoTNtTCbw2izlA8xxs4uNeOi8ZGWhSWV3
         6erA==
X-Gm-Message-State: AB4q+uEGZK4d8qmI7tUfQm8J1W5gKdEb8g7oyEB0iYex0Z1+N0Ih/oxc
	+2xW3rGLlmgE36+PW9/Q0zgcWoJPp73uxKdCGcEy3Q6mtIIcBDwP++53iNRQVAM0RtA=
X-Gm-Gg: AZFdTZcyv50wLflSAePCDZqowyy3OKV33X+k6IZIBCq3766EYwAVV30WGoAhGBmHl6t
	wVu1omQ9POc0uRoiOo1r/VmRqN0I5yrnkV/PxRQpyQTQG2/Ofj3fHOumxi05LmwKlkvCeOeUoIJ
	8ZUqIKFq03DIXBzQiRuad2ZgUVMYcaZmZZBkko55R2l15WadJmlpZ3JWksc7vpK4+HiW+bI/HA4
	2uFZJHouewGYkTorI57KXAymA7h5ZnE4J2dPrlsH+lrFPie9LkYVDIsKDtzgLs2LLY3400Ff23E
	OhgNJTWFQFQdnP2mCCD6rccBWHPXvj0aVmvjCFkzno3SglfaPSb1L/0+kV/BFpen3NBpUxDCYef
	+gp3kEg0EVU+ejZtmSeLWfqdC9Xnsaqm5kkwLBgWQZuzXgh8AYxSnKZcdpEGa3XuMROwnak87FW
	PS4+40x2x+W/jn99wkcQYaPriE+nMlaS/nwPqFvacVo+XUTJeCfsR9wI+1VfX852F/iyIlt583O
	EMY00yb3XffOFK9IDESs61yGGFih7Ed2e/hpDfbb5PLLWrUmhHkLzmF6rUt7nB3xoYATPpdvbp0
	AIpznZTfqTVekhRl7To+z+oHoMdd+W8gSK4j848jkeEagmtgjU8o3eq7oexw2Ubbs0jX9MDAxYR
	6gxZk4M51w0xYnchVwtGguedEuYzWSh8PB43UgP3YMc9uqGp+DWedXP6NEmV1zN6fSxh8wSia0M
	UpSjFK7qHlrdvAsu5wH2KaAM1AnkthO6g19I5NBe6mFqIc3Nqu9au4GHeCkS/547O6EOnHXjhSY
	JEvZz2pQS+anJ04Y0hrByETu0UD9RizKV8FQqjUi+b4dGpoClrs98f/hhMrSNhzYI3C8jPR8+fS
	Bg==
X-Received: by 2002:a5d:5e8b:0:b0:4a5:2e5b:51c2 with SMTP id ffacd0b85a97d-4e33ea6c14bmr5881438f8f.29.1797008724516;
        Fri, 11 Dec 2026 09:05:24 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290baa3sm6291061f8f.46.2026.12.11.09.05.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:05:24 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Ryan Walklin <ryan@testtoast.com>,
 Andre Przywara <andre.przywara@arm.com>, aiyengar1990@gmail.com
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Arun Iyengar <aiyengar1990@gmail.com>
Subject:
 Re: [PATCH v4 0/2] arm64: dts: allwinner: h616: Orange Pi Zero2 GPU DVFS
Date: Fri, 11 Dec 2026 18:05:22 +0100
Message-ID: <xb9KDutKStGzF6YkqbzRqg@gmail.com>
In-Reply-To: <20261211-h616-zero2-dt-v4-0-51730d5bcd90@gmail.com>
References: <20261211-h616-zero2-dt-v4-0-51730d5bcd90@gmail.com>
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

Dne petek, 11. december 2026 ob 05:48:11 Srednjeevropski standardni =C4=8Da=
s je Arun Iyengar via B4 Relay napisal(a):
> Patches 1-4 and 7 of v3 were applied to sunxi/dt-for-7.5 [1]. This
> v4 contains the two that were not:
>=20
> - orangepi-zero2: Keep VDD-SYS at or above 900 mV
> - orangepi-zero2: Enable GPU DVFS
>=20
> GPU_CLK1 note on v3 3/7: with 1/2 the GPU rail of this board stays at
> or above 900 mV, and the OPP table allows 420 MHz from 850 mV, so the
> 400 MHz temporary clock is inside the table here. The divider change
> is not part of this series.
>=20
> Tested on an Orange Pi Zero2 with both patches (900 mV floor): with
> the VE at the vendor rate of 624 MHz, 36 Main10 and 72 other 4K decodes
> at 82 C and above were bit-exact. One earlier run at 900 mV had 3 of 8
> Main10 decodes bad, for a cause that was not found. Control runs with a
> lower floor: at 810 mV and the VE at 600 MHz, 6 of 13 4K H.265 decodes
> were bit-exact; at 890 mV and 624 MHz one hot (82 C) 4K Main10 decode
> was corrupt. The floor is 900 mV, the DCDCC power-on default, rather
> than 890 mV. "make CHECK_DTBS=3Dy W=3D1" gives no new warnings for this
> board.

IIRC VDD-SYS is adjusted in boot0 BSP loader according to IC bin. Can
you check that? If so, it is maybe better handled in bootloader.

Sashiko comment for GPU OPP table is correct. What I'm missing here is
test which rapidly switches between all GPU OPP entries during load.
In the past, exactly missing ramp delay in regulator node or driver was
the cause for GPU crashes:
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?=
id=3D29219e5254abb48aa98feb1b5d7e7002bc917cec

Best regards,
Jernej

>=20
> [1] 7d86907c33fb, 05006ae70803, e39ccc7f7493, ce0fd2bf5732,
>     e51eaff703b1
>=20
> These patches were written with Claude (Anthropic); I reviewed and
> tested them.
>=20
> ---
> Changes in v4:
> - Only the two patches not applied from v3, renumbered 1/2 and 2/2,
>   rebased on sunxi/dt-for-7.5 2a36207d0e7b.
> - 1/2: shorter message, drop the regulator-core sentence (Chen-Yu
>   Tsai) and the incorrect vendor BSP sentence; why 900 mV and not
>   890 mV, and the test numbers, are in this cover.
> - 2/2: drop the driver detail from the message (Chen-Yu Tsai).
> - Link to v3: https://patch.msgid.link/20261112-h616-zero2-dt-v3-0-1cd266=
4230c8@gmail.com
>=20
> Changes in v3:
> - Dropped "orangepi-zero2: Add i2c aliases": the extension connector
>   is not covered by the board DT, an overlay that enables a header bus
>   can add its alias (Jernej Skrabec).
> - Link to v2: https://patch.msgid.link/20261111-h616-zero2-dt-v2-0-88d803=
0fc975@gmail.com
>=20
> Changes in v2:
> - h616: Add GPU OPP table: use <target target max> voltage triplets
>   like the H6 GPU OPP table, so that boards whose GPU supply cannot
>   reach an OPP's target voltage lose that OPP instead of running it
>   undervolted (found by the Sashiko AI review). No change on the
>   Orange Pi Zero2 (AXP305 DCDCC at 900 to 990 mV keeps all ten OPPs).
> - Link to v1: https://patch.msgid.link/20261110-h616-zero2-dt-v1-0-05506d=
760f21@gmail.com
>=20
> ---
> Arun Iyengar (2):
>       arm64: dts: allwinner: orangepi-zero2: Keep VDD-SYS at or above 900=
 mV
>       arm64: dts: allwinner: orangepi-zero2: Enable GPU DVFS
>=20
>  arch/arm64/boot/dts/allwinner/sun50i-h616-orangepi-zero2.dts | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> ---
> base-commit: 2a36207d0e7b2d347b502f606eb092298d296c33
> change-id: 20261110-h616-zero2-dt-acb4ccecaa0f
>=20
> Best regards,
> -- =20
> Arun Iyengar <aiyengar1990@gmail.com>
>=20
>=20
>=20




