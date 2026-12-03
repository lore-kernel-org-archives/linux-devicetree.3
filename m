Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796286198;
	b=F/nxgjoGW+YOsxL1ekd/CukBORq4Dze7+eeNSA+Mk8fSarRcBoxVll50m01Ow8KiCk+U
	 CQY4XZtl4JonD5X0H2x8CbaLZw2b+wxCV1pAevL8wDM8Dlc+vZdxq5iKS6XE2yA5FmmjI
	 fEJnkMzhfaUtH9KNeG0KIKFejmT02UdfWRqw/yjqfTrc9IKm4M5rP/78cE+hjAL1xWGlw
	 7iOJlxxEoXBSOT6hRuTc/PV2nmuSuLjoE8kItLlUovSayqP5LZoBYhY5Jz+XeELCOF0yn
	 i6qxROQHahgHrcW1UXID16m6K3GKQzw/NMHiZRsX4pexzM8GnU6Jrzt+NpE79zEFTjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UuY2/ro2bXgpEopk5eBB+Y8qAjZOFAgBvoXk+7GhUvk=;
	b=tHHMef4PskqHFCxenF0UEVCi1j+HYWgGM3j4ylNPga2AxsHDCKGix3JN70t26N8jWPDP
	 o9PiqTLfjIa/PWsfUfJ8UN4e8RAMRfvJQQF6zi9qa5fTSydxlu2rPfuVVXnBfWepJvZhY
	 YVp6gWajbHhhnMTA4gLtO/UuDlGi1ZZlksLAND15mr/hJfOsoGQFRq64bW7l2kBxAhO9H
	 RRsLfdYzAQWMEpdgqUAtfnmUUNwdv5xifkui7fHhjYVk7uuiKzTdaktheBbqAB6LqAAu1
	 3+RbeNPx87EVw8psl9lWNV8IVM1LzAqQ/yFI+G7I7IgUgzr//gQkbVVpPbknSCirvJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQldcZBn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6197D606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6197D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQldcZBn
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55ade1de0b4so156447481cf.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 00:23:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796286197; cv=none;
        d=google.com; s=arc-20260327;
        b=VZ2pErsJy+rHGYHoZCJ+eVQZIlg5ZV549pLWGQxm/l73nb5tUeL4Hawn5uipEDarx5
         p8sNuC+mWxFCC7O3S+lG+TA7HYaAWDSMZBwiGs8andWh/yKpSK8AzjI5tbsHDtAq0Vlu
         WJcFCP0zPOYKo4wy3Sa2bRdwnHJddydMiRtfkwHITtX+vFgaACVTvsDffLfXgQ18yW2N
         3DcQ+lD3EsTtsP2k0XWJ4LIO2tVsmCjCG9hJj9G2svxPNcpYIIoaFJZX+IXGGm0Y8Fp7
         NOw9DBDHQ+lorzblCUhPXocDWrMOs2jBR8yR815aPgKAWZgnuC17XylE+a5aLyxkGofI
         TM4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UuY2/ro2bXgpEopk5eBB+Y8qAjZOFAgBvoXk+7GhUvk=;
        fh=eX1e/lsOK7+tpD1QEa36wyCzvsOlPbTjeUlcnswqjh0=;
        b=jtsTmu+NzlVtAdEp0NCxPYpt9+iR+u0ZmU1HMNgPCfBH4/Bm3jSxfOCJf84O7J9lIb
         UZhKkTWyLem76sbHC2Rm2544aqGdUuRPTIPHp58DHkQrgG120GczPrDcKPwoz+K1NSBT
         VNlnHYd+MBm9sajtOiofe8e1s7h0PZxGaES1GTiXV8rITv/P63Sin0LgzRbyEcJT0fEu
         bG9l2ogS2XsjCqYZVSs9IKagWfdYLzgm5wxi9vDc3OwbZWLN9QGpQntEDs12D9S4lSVJ
         PuPJS2C4ZZhwd00+X7gPFhtm7xzxS8Q2OHMZqIVKiRlk9CGonN7pDrGYVV/DKjqQGbKd
         7xUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796286197; x=1796890997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UuY2/ro2bXgpEopk5eBB+Y8qAjZOFAgBvoXk+7GhUvk=;
        b=JQldcZBnfHl5YLwTf/uFU+Bdbc0s2fP+l06zZg6e3nyLwBG3gkeN55VDxuZ6hdXAcp
         y2F7fn0yRjuWN1ebPoSrPmtPLG1MRd+k4KpGNHVb3i3qS3dvd0cR7MlurmAV8AQnUgjq
         fr2Buu7IfnTj/er1hCN1X6rkugquvHayghj9mUB9YLwZKknol9JeSmKyx+o7j5oW4h5O
         UM9SUmm+fChCunSVDlf/0WRbEKHk8djovAnoSXHJwjqby81JClrKANHnHGc4bQPYCGvz
         1Jn/LBS9Q/OvhfbtC+qWYmNxhgohha6pMay/GHV7w2cx/Vmxd/XDsuakoWO+JISBAnlO
         6Gjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286197; x=1796890997;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UuY2/ro2bXgpEopk5eBB+Y8qAjZOFAgBvoXk+7GhUvk=;
        b=jKzgbaBJ8wsPqHCXyLqSjetY6An5RHErZevm/EF9OHbPsu5AlSi3+x0Soq3c8FZSyS
         qDHOP8TuI4dWLmUCHysuwXwgHPG4e5HSpsF9ZGuOnGVtWQ4spinSfxJUOoP2+R566+w+
         RoSjJDaaRm3s/9Htl01ZxyBA7H6Lww0IBBHTfbHKyRC5aQRTp6fb/YS/3uN908iFCJvQ
         ZDAhoYpMl6w1wzWYsynpqufP5cbbJLQF6Oh9tqXjRhnUjM9JBZLCAwMPr7KOjIy+02Ue
         rbRMD9RnBnt7yAbdRBURSJ6i/p7Bh1nlO8Bo6uwimFSWKivqfDDqFH/t3ze4sAEDOGtU
         9I2w==
X-Forwarded-Encrypted: i=1; AL+hErGTbDrFqKn3TXYbK8hUW2/ISmETFSl+5s23dBKPlirG6tSw3qTAjst1kz5LtZx2NmQ6jnqimdz9o+Iw@vger.kernel.org
X-Gm-Message-State: APuU4Z++thy9Cm+Xr5zDAU9NlVg/FRyJFkk0jRHGgaazmSdwU6h2pRTH
	fiohk1X+87+saL99gMwreF2oOpNLMYRdUbJRNttbLUU+UiwyZkQpOWKIPLC3PnywU+fWYWsfn1w
	ElNYLzQUhKrHJinpAXxAcuOp8oY0njaw=
X-Gm-Gg: AZFdTZcvfJXBWqhrjYQ2t/CMTw0XuBtpPdOYl5c3cy4HW7oK0493lbx9vdcrhT1mdyX
	FDviLXM2Ka8BNo/xyaLAaAMoVjGenn8MscGA2FVzJrCMrJEkPVPTSSDLO3HY5BO4j/WCCEL04S5
	ygtw7y374C0gIkofF0hmWAIv/ebdb+mFtWTrvWPt0CfVad+1MlErvehN8Pb1K9EzHdJx43Uz2ge
	PfLIOuOQ7htXHy+ytx81JL1Ob7WpFRjG/swDjf6QjjXXXuAczZlqghVvYGj1nJiUpoNVSyiQ5zX
	JAh1kAPnlyRHgpNh5M6KllU4rHWlHLMRvxYd9THC+5ANDbJbvB84qqqyEKhBfGPTUlhMl9Idbpq
	S7g5GZdTGjKb3OhnaP3tjITOOGD58utCgsm07aCf4/OIPn6AvK9BRBvaW6zltAtpc5jSsU4o=
X-Received: by 2002:a05:622a:60e:b0:53f:8b6e:5380 with SMTP id
 d75a77b69052e-55d76b25d99mr810480121cf.62.1796286197257; Thu, 03 Dec 2026
 00:23:17 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-sdhi_rzg3l-v3-0-67cdc83b7e48@bp.renesas.com>
In-Reply-To: <20261124-sdhi_rzg3l-v3-0-67cdc83b7e48@bp.renesas.com>
From: Biju Das <biju.das.au@gmail.com>
Date: Thu, 3 Dec 2026 08:23:06 +0000
X-Gm-Features: Aa3M54o2V63SEMnKiMdtXLAldsbk27qIMJik_c7irJ4R_FFqC3ycMlFUvh0fiEY
Message-ID: <CADT+UeCvnDtDdDjv6_PVDGVkgfByhLTgFRDAKa7OOD89M1TyUA@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] Enable RZ/G3L SDHI
To: Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>, 
	Geert Uytterhoeven <geert@linux-m68k.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi All,

On Tue, Nov 24, 2026 at 4:57=E2=80=AFPM Biju Das <biju.das.au@gmail.com> wr=
ote:
>
> This patch series enable eMMC on SDHI0 and SDHI1 on SDHI2
>
> This patch series is depend upon [1]
> [1] https://lore.kernel.org/all/20261104-usb_rzg3l-v8-0-ab109c4bd108@bp.r=
enesas.com/
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> ---
> Changes in v3:
> - Fixed syntax error in sdhi1 #else branch.
> - Added generic node name vqmmc-sd0-pvdd for GPIO regulator.
> - Retained the tag as the change is trivial.
> - Link to v2: https://lore.kernel.org/r/20261123-sdhi_rzg3l-v2-0-bad3a635=
8849@bp.renesas.com
>
> Changes in v2:
> - Disabled sdhi1 when RZ_BOOT_MODE3 is 0, so its pinctrl and regulators
>   are not left enabled.
> - Fixed the typo RZG2L_PORT_PINMUX -> RZG3L_PORT_PINMUX.
> - Added a comment about the SD power signal.
> - Collected tags.
> - Link to v1: https://lore.kernel.org/r/20261112-sdhi_rzg3l-v1-0-ca30b209=
615d@bp.renesas.com
>
> ---
> Biju Das (3):
>       arm64: dts: renesas: r9a08g046: Add SDHI nodes for RZ/G3L SoC and S=
DHI1 pincontrol on SMARC EVK
>       arm64: dts: renesas: rzg3l-smarc-som: Enable SD/eMMC on SDHI0
>       arm64: dts: renesas: rzg3l-smarc-som: Enable SDHI2
>
>  arch/arm64/boot/dts/renesas/r9a08g046.dtsi         |  73 ++++++-
>  arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts | 104 ++++++++++
>  arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi   | 231 +++++++++++++++=
++++++
>  3 files changed, 407 insertions(+), 1 deletion(-)
> ---
> base-commit: 3191063649dbf7c0d0b768e1f3655e4c5fc6edb5
> change-id: 20261112-sdhi_rzg3l-e0c7dbf7cfdd
>
> Best regards,
> --
> Biju Das <biju.das.jz@bp.renesas.com>
>

Gentle ping.

Cheers,
Biju
