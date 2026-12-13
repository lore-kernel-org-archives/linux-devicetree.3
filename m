Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797177822;
	b=kT+46hFDsf0+eahRPS6blMD0jPrGrQ2W4KcUM20gaEnRxj8aCUaZqrP9TTdMxjZol1Ax
	 xegpIPULZtnO3lOTbPyaAuDmAluz6uR+aKVNa1VvTtiXiXht6GOBxzxrXKdzjFiC9s7Nu
	 9z43JPA2Vo1JFONKdc/moI9JqOb+IQLGHHjesFlh21FC7+v2ML5U7Qr6AEpp94ijkXvN8
	 VIMKwEea77ZrD/NOEU4y+VLX/rbB9KdpMcT+OxH+7Vpep2D766VI3JX3Ga9QGmWg9cDMm
	 lVSqjuvOU/3iE8p0PNFVvnxBoFbEznP1ibVTxWo3PxBgBKKBiO56fsOHHKneIf5RVwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WS3aS4f4OrnMC+07Z0KAt3S3NVboiJ0QsyGRFki8YwU=;
	b=tFi4XvmwIJSpqBUEymPk5kj2nZKA0meS6Ls1mNjIuRFv9DbZ0UPrf/Ym2bCySF1VV5Fa
	 9EkIKIakWCKTzwiECOIIZHRFSAt6iCtwVRuzrkukS2ihOBkKlCg1N6UA2MKKU4cHo7gU/
	 bqCRPp00vRZpzMYC9epLPLFtoyTZN6gFiU76v4qmjSporT5g0ub1LL2Pebl6K9fMaEroP
	 qt/7+9iyfOXF7KdSR1B4FJmhpiDqlHUFhJrV6MLY1uCnwbkX74f7NbnHQKHTYrqLrAqtr
	 Ebv/zIRt0kkr7c/3s9VxKN6tpW6wCxtbuqW6YuHypzDH0mIJWfL09lvhUzBS2bcwOpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jT1N3fm0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FFA606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 16:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34FFA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jT1N3fm0
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38699cf08dfso3732379eec.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 08:03:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797177821; cv=none;
        d=google.com; s=arc-20260327;
        b=eoxca89u6F55dCrzI1dOeeH8PXsNvFW/gScQfniWyDkisbmm5z8naLE4wAbSDOgiQt
         FFgqlEWZOVAGZKzSCz3F5TI35RYSVY+SmDT8EOQUSSqCJiKfR186XmUfEfiH1EebjNOD
         +APYnGfVFFzW5c//CW9Z97gf4qezvWgtVAwYjWUSfzKeG64pJGH1koHqeislgM+DwChu
         i6WgcQdpBTlOYatJCX6WZ/uGuWTdQzvcRtEvcAiFNv2Dda5xAogSQT9Hc2KV7HvYS0LX
         YAWo0+2KsJEQFBfg78i/rfJAU1EPn+tdxGYVz0dQUpdcOjC2MgM3MivGi7oX78znP6DL
         kgDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WS3aS4f4OrnMC+07Z0KAt3S3NVboiJ0QsyGRFki8YwU=;
        fh=jd9wH4ePRmjr5Wy6hEZxdsJsJflosFw0b0g3ZSwUTWw=;
        b=B3nFouc4j1bHwxXttn22AOCvriManRrHk7T1MMNUEN0qyerAiKArR2OGEyJDVMmXFr
         pNtRhz37kggjLKB6bZnB73VItegxxfGHJ8EXEcrbwqySC2DlXV6J394YIEj58FMO/4k1
         MdKj1CzMhaxaDxXLiZVVbSxGCbCxmbdcI25loP/EpdcGRj8Zl/qbs5HcF9dEMRYDqOuF
         K9xISNUIt7NkZHWqjy51QZ3fP+Vnyhj3Iy1aO2kUaRPe1Wo9p6RbHg0BqAtan2XyLKoP
         9xmo7QGlE2oUxi9Pg3J/LSL0gJaBtTcZIZ5Ww9lXPEydy4uOo2orYZ92nTkcUVUdkoPA
         BWdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797177821; x=1797782621; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WS3aS4f4OrnMC+07Z0KAt3S3NVboiJ0QsyGRFki8YwU=;
        b=jT1N3fm0IVSYHcjsrJF3GUN3s64FN7uytBXKkeb1OVyl4BQrcdISEjDHcQE3wmXIe0
         bJsnRbg6BUMp+Zg+LI/nUqcVdUCf3I2vZyXfMMbL2GnAP7tCAiBuewlC8KC9v1oxC+kB
         5oUFdKtNSy2+wjSMXYEqrRZijkL7J6o1cp80PDm2MekBsisFzoZDrVlVtF1+TD6ThQ7h
         pB8M8mEVF2eqZt5PdzLIZat9wkUrAW7Hs9l4qhZq623ULhNy0PXRBaF1OPhcDf/haG7C
         9U3kpyMoBf5DXWNgsdXX5KzJAcNDdHgBEQkYMlgQ0/mulMDUOSQzH41ZjRCQf9X5+b8c
         AGTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797177821; x=1797782621;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WS3aS4f4OrnMC+07Z0KAt3S3NVboiJ0QsyGRFki8YwU=;
        b=DKsixnZCsFBpY6BVSSbtZmirYMIpKpP+uLh3bYjryWCXpZDaF59mYhpZyh05gGP1kH
         0ZTH4zItq6E14fFKKZit9+0ECwnQMZ+5x38KTqVTZfwvNSpSXUIknb4UDF8Geu7gxCWh
         sRUQDKd7od8B1X41Fy6gQNms//jzobazB9DM90dT78zHZOpc/rg8kDdA1iYGPUvBmMvP
         8BXitAiaUYyot5EWXd16JZE+DSKLv+3mv6OAdxYGyXFutrRCGsiv5yrMnTFwIpWhlXTr
         jBepz2e7Ccxz3q1HFciV5pICznwhOCeHTPYMPykspSmv87TRtwbi4Tlw3yKHg2fbqOhs
         KUbg==
X-Forwarded-Encrypted: i=1; AL+hErFO6sF0Pan9qGxeg2GGKzi8d9m+7WISbTBc684u7X57b57SU6QNGvRXuc0XNznSv+NjGmKIC0lHTq0q@vger.kernel.org
X-Gm-Message-State: AB4q+uENo6Way/rG4KzvXHHCeRI4KzoaTOCVKTnR7tGNoca/WZExFjVO
	+7P0WGPXr3gKxMy1/pJ7TGbiHMvsBMAImkFo3LfsMWE9/Rikh8Q4tzex2a82ommUPMt+Bmlwlel
	/+Vf4fpAVDXTmtp6/R7ThXvYx2vHNa7A=
X-Gm-Gg: AZFdTZfO2tqFiePghtEz4jWIuIxvWGULAwS7uXj0VDnP2wnoq0baG7EGdG5aePPsujY
	2/+nQyzyxeu/VflAEHPDBY6uV2A8eASssKCSFgbMc2MjJqPIGVDq77+hmG6lQgccXT9Ql+/78/2
	EJqgVZlfRZ/NkeyFA937bf+3HhXB17HLp4ItW6XslLituKUe/rtcdgQeQ+Tc4rBSFSjYqwwQhKh
	lZpl2WtlQtuv1NPkd9xfb7mIJ0kfONQ9ZkfcIzEpU8TzGG1wKRxa8ZlKZSFKBa9jRvOxWlKnuCE
	PJUUlmyGezWx4ZTlDb19o9JPiGRY8FdvzX0jpEHJaDtynWNweUW7cqk9t4Q5dbWjLFvtioAYeyL
	Fn3wq2P8Rp5Ke1TVn1CFdf9PPtZX/2ZG2SOddgH7LJp8wWi2y8NGSE2YUYWi0xJPxYvFWQHUp+p
	vqEMj0fnen01gHWA0gO63GAKLvozaUtg==
X-Received: by 2002:a05:7300:5b83:b0:386:fbc1:95ca with SMTP id
 5a478bee46e88-389fc97a7c4mr4790697eec.33.1797177821212; Sun, 13 Dec 2026
 08:03:41 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213154802.5990-1-sidchintamaneni@gmail.com>
In-Reply-To: <20261213154802.5990-1-sidchintamaneni@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sun, 13 Dec 2026 18:03:30 +0200
X-Gm-Features: Aa3M54qNbxZ1ucP6yvXfG6Uo8QcdcEUzBW8ZW6O-IqYb5aung1P-QOeBKp7a2zA
Message-ID: <CAPVz0n0XiheJJ8w2xP2h10rFCrCW-0P1xFeebT5Rkky++CFk=w@mail.gmail.com>
Subject: Re: [PATCH] ARM: tegra: tegra114: add missing nvidia,sample-rate to
 the DFLL node
To: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mikko Perttunen <mperttunen@nvidia.com>, linux-tegra@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BD=D0=B4, 13 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 17:4=
8 Siddharth Chintamaneni
<sidchintamaneni@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> The nvidia,tegra124-dfll binding requires nvidia,sample-rate, and the
> clk-dfll driver fails probe with -EINVAL in dfll_fetch_common_params()
> if it is missing. The Tegra114 DFLL node in tegra114.dtsi omits this
> property, so any Tegra114 board DT that enables the DFLL without
> providing its own nvidia,sample-rate fails to probe it and gets no
> DFLL-backed CPU DVFS.
>
> Add nvidia,sample-rate =3D <12500> to tegra114.dtsi, matching
> tegra124.dtsi. Existing boards that already specify a board-specific
> value (such as tegra114-asus-tf701t.dts) continue to override it.
>
> Tested on a Microsoft Surface 2 (Tegra114) with the DFLL enabled in the
> board DT: clk-dfll probes, cpufreq-dt registers 17 OPPs, and the CPUs
> scale up to 1.9125 GHz.
>
> Fixes: 93ff9ffaf343 ("ARM: tegra: Add DFLL clock support for Tegra114")
> Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
> ---
>  arch/arm/boot/dts/nvidia/tegra114.dtsi | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/arch/arm/boot/dts/nvidia/tegra114.dtsi b/arch/arm/boot/dts/n=
vidia/tegra114.dtsi
> index a5958f3a965b2..74c35fa3a4187 100644
> --- a/arch/arm/boot/dts/nvidia/tegra114.dtsi
> +++ b/arch/arm/boot/dts/nvidia/tegra114.dtsi
> @@ -987,6 +987,7 @@ dfll: clock@70110000 {
>                 reset-names =3D "dvco";
>                 #clock-cells =3D <0>;
>                 clock-output-names =3D "dfllCPU_out";
> +               nvidia,sample-rate =3D <12500>;
>                 nvidia,droop-ctrl =3D <0x00000f00>;
>                 nvidia,force-mode =3D <1>;
>                 nvidia,cf =3D <10>;
> --
> 2.50.1 (Apple Git-155)
>

NAK, nvidia,sample-rate was now added deliberately since 12500 rate
may damage other Tegra114 devices if they do not overwrite it. See
here https://lore.kernel.org/lkml/12734451.O9o76ZdvQC@senjougahara/
