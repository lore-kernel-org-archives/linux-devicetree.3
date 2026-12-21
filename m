Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839565;
	b=XZqIEcIOqMoAfpQuznRrnsd5MdGJeYgFNjdLgZ8ejb/yeOb90E+7q/Bbny4Ix0VnE/mV
	 LAS+rv0TdQllXTRY6DDFUXVleBT8GzILuh3avR2mnfNqcmHOIfpNKd3UGCpLM8Q8zEXxV
	 N+cImDN8pIol510Zn8HlWsWq3xBM3Mlgpc7cPGs/ybfFxRVn3b8C2UJh6fl6R2MnMxSwl
	 DBH67Hmc27BZK6F/klRendgQ2sFz4TIQNv6TSO8hteVokAcxRFVWVOR+o3RjA20CoSXxF
	 eUWQ/TYLoSPymiGGSd7odCp5UNfagQ87NZEGd/bXykP/nhDWdha8mA3LVeZcsRvLFeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ub5qtezqIVdNcU87B/dEVZoxn7spYyGb9pd/N+8shKI=;
	b=KuejVx0rj9FT53M/Vne0/m4UYQ4ujW5HgVz1YJ2naQMo0e0xwC24fB5rHAxHZI+lo6PH
	 tD+PAPPIQQNDH+QgPcPkygSLZVV7bfRa/+9GE0Brj8w5K7TDlCD7Q9BGj/n2lUKVYEHrJ
	 w/NMPyo1thRjW6XxA21hJJbAWkhYO/kRBqTGoMKM7r3hSmsd3L1jRep7zTKIWQq5hgw72
	 4P60JPLWUdnnP8F7ua7GggRI2bRKEHalFS7+ISLhnt43CbHoC/egT+fMmhlPCakZR3bda
	 IagOxvG1r53uJ3x4c02eDvpC5rA9c4lPP0H++hyE4RxKjFpNbJeWJop6pfRiAFYcing==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQKkBarf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45FB606A684
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 07:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B45FB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQKkBarf
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387486ad5abso7064271eec.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 23:52:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797839564; cv=none;
        d=google.com; s=arc-20260327;
        b=BneAPJQ1rjx0qKVzGGCZl3IfLv6GubqyLi6Lv5oNINwT2a/jxGChblT7yDnVVb/jV+
         ZFi7KxWBI5DKa+PMkwRo1eALJsE0o14Piaa5S2KIMr+1CRKy93lRzFbtJYiNNerW9ti5
         Ds1wwemNQaZ0muiPHutQc+TbcfCN13kIogsM47glGEZDW/9Y75iOehhpgwBFSSJHiu96
         ek6YvMPVcrq/Jn2jbw9BOCVPq0Jlz1eeWsr0OwWRRvLwp3QYW7MkvEj2QW1i/ft6JW6U
         uzxYCsVPuLWs3XVXIgp7G4u/kmmoSYDvhpHopruNVm2xd2nTrsArAKfv5ZhNgIY7cUhO
         fV0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ub5qtezqIVdNcU87B/dEVZoxn7spYyGb9pd/N+8shKI=;
        fh=izgGAAU7ASEcoONmkU92d0HpXnZHPQ2PDd2DzJrycPA=;
        b=qsCbnSfLvvXuhsN7hg2eMBLiPHSTMNjc9f7KAgJNCvjHHQCE/s5vdg9wqs93125xB3
         mM3xaAwukh3Myc8FESHNU5GviuStdiv47fUHMm/i0OYaPuRjSDVTU4Lr4j/uoym+ZVJn
         36DIVf+y1pFB0Fq9svXbhECwOdv64zO9ZDtAkGQBn4I1Xy71wFea0euYHiNZGEv5NLKl
         4GJ6j0ad1HS/a35IhSJPWPWzGwgmtn6izDfDUhYEjRX1+HPPbC5FdHd3LCOJ7/9v03gp
         oZOtC4c5CoSXql/LIzRGIoB1FVm3WR78bXQUOnsGJxQ9kT91/0kw/pJxssoAVkCgSv41
         uQRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839564; x=1798444364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ub5qtezqIVdNcU87B/dEVZoxn7spYyGb9pd/N+8shKI=;
        b=UQKkBarfgGapwWXO+m+mZIRTh83S+nCcl9S5tyA3RUY+WdrsPdZtNcfYENFrHRA5UV
         wKb3P81c4c4DUcL48NRMTZ2ATy+dv3kJanMUKwDyMT0zwYJnwapABdxC0yfQKfuwRZpv
         hL2IJyFdEHD5OEc/LVPAh5gX8eHXylXaN8xQo2aj0CBk0xDT2ceHCj2jM/6DYtIfpg+j
         RKTVXOthNk9nHX3MNUSefDjisTy9qQ6wDIZBfWcllbKJTKabwbq5YGzVigRhCcpnsttC
         AcjVIwzsfjalCBvfz5Y5UP3b0qDO4hxK4grynnlhDGPJvzmBFvPFPmonkqbqO2i73bsO
         Neiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839564; x=1798444364;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ub5qtezqIVdNcU87B/dEVZoxn7spYyGb9pd/N+8shKI=;
        b=fW0oc60rgPPlHG5MP0/XpGgRI25DlQuxLL8xFrA0ib6pHIG/qolBkRgXMt5Iac0DwI
         cjeam8y9BxlTes34sTM4pmXLr0pLTHA2Pfga6MO2W7gebggpYEXNfNKstTU+YQtvIKyR
         DP9aLpbuOXPm5YWxgjY/odD8SiYV8gzVFqf5nuAawreBb62oMN7a9jjXJdjqvW08+V7s
         ub0CiFTezMEeXehyII1GQcl1DmlF1+NiRvjLnBqE46wvLBM4i3pNkwgSqlZpB3Hpb1G5
         SeVSbVdVqlXI03e56a5z1934IKEPtEUY9LuxHIA9/NX4ggtVGwuovAc2xkxjxRSA8Nw6
         1sFg==
X-Forwarded-Encrypted: i=1; AL+hErFFxJxCFL/ZZiKkilegJ2yIBor05gJNeBpeNNWlSukqh7/6yhAeZWUYfvA8z9ybctqcdIdiWOuvnGws@vger.kernel.org
X-Gm-Message-State: AB4q+uGv45/k2N0+/becTInnFblsVfgKQyqDHjwgne1yFwagbkZHFygm
	W+4EAt71O8jCwT5iu4m03gL8vliFDAdMQPwAvF3HeddlKqZN0Tr9ClZ/JORbwCpIRpj/GBK9kmJ
	DJu6BTKQe5HGvOOUHZazVGr6G9UIibII=
X-Gm-Gg: AZFdTZe7+jznsOM4mkMiyfcibwaifG6O8Bn0PLH+5sugkZJBfmHkC4k0zgtk3tiVuaH
	v8Z8w8XwUyCysiT362XVm1/xwlLTfyuPHWVX54LJ8oS97avqa6wZti/hg+SzZfacjMtkq5hrWPD
	opU16fCR49DSZaSdiHi9lMJVCqPW7YmrqN9upUwRZ03RTRpkYxKPpMUk7QWr3JylTIaFQa0L77f
	0ABAykBC+lRtE2AIRbrspq03RHj1uN8gv1aoMzrtBzzaAMELa3HZGWhgABvv3EDQTMTlzJk8lgJ
	IjP9WwnF7hMZLS8nZ7Fee7LJoIZhpKxXDNRTZ5g2Q+8sZbEBbFjiLk68tooFAv5KIyl2OxF6rp8
	bWDdvvyEQOazSkEk+QvaT8pkargVNNTj3ekLdGHVdw6Ab7Cm9MzwN1czn4aKiXcWbB9PKEqeGAP
	r4pnJgsWhHUiLVZPKRkY+aEG5BewxWPrgU16iJpOdI0yLSgIOeIUi9
X-Received: by 2002:a05:693c:41d4:10b0:38a:ac63:84a with SMTP id
 5a478bee46e88-38aac630ac2mr3835630eec.30.1797839563805; Sun, 20 Dec 2026
 23:52:43 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220-lg-lh500wx1-panel-v1-0-e4a5719727f0@gmail.com> <20261220-lg-lh500wx1-panel-v1-3-e4a5719727f0@gmail.com>
In-Reply-To: <20261220-lg-lh500wx1-panel-v1-3-e4a5719727f0@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 21 Dec 2026 09:52:32 +0200
X-Gm-Features: Aa3M54o7MPD_ZdNTbEH5Ab_ObrDcj175WzEIPplYvCwlH-G2nNpGJoxzuMJDUW0
Message-ID: <CAPVz0n2_mRLg5b_kTLm+o5+2z_vbF+YLXHqq4REcqn7X=_WDOw@mail.gmail.com>
Subject: Re: [PATCH 3/4] ARM: tegra: roth: Add the panel reset GPIO
To: azkali.limited@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BD=D0=B4, 20 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 06:5=
5 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> The LH500WX1-SD03 reset line is wired to PH3, as in the NVIDIA
> downstream board file. Describe it so the panel driver can reset the
> panel before running its init sequence.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  arch/arm/boot/dts/nvidia/tegra114-roth.dts | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/arch/arm/boot/dts/nvidia/tegra114-roth.dts b/arch/arm/boot/d=
ts/nvidia/tegra114-roth.dts
> index f48d5c37e848..c73894b3e830 100644
> --- a/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> +++ b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> @@ -45,6 +45,7 @@ panel@0 {
>
>                                 power-supply =3D <&vdd_lcd>;
>                                 backlight =3D <&backlight>;
> +                               reset-gpios =3D <&gpio TEGRA_GPIO(H, 3) G=
PIO_ACTIVE_LOW>;
>                         };
>                 };
>         };
>
> --
> 2.56.1
>

You should squash this patch with patch 4 since you are making
adjustments to the new layout in the same node, changing it gradually
will cause problems with application and bisectability.
