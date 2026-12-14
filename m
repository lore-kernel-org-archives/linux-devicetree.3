Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797285517;
	b=oaayIL82D5lbjrErdNukjuwnpBI8yFcMACTeRJ8TWGWmIOVdV7uQ91sEHHopypiX67gT
	 4ygzr3muF+kcqv4cX4uHhAQKiFTlPDPVokV3E9oVEOd+vh/zt7Fz/AbGVg/ZIdkkBXXlj
	 VHztt5Nat6EEliaagLQup21b8Ja4xP4NpcWG1NjHZsURZ62m3wX8Z1LnYL3I45pOIpZCj
	 6Em/nFSp4dDfXMzAJA31esKdCXmPdKl/Jvrwhb1LqmC8gs3yofiDhna8+FzYOstutlM6u
	 UW9tE5F00g0sZ0ge6OC8/Kmuoj62P5bgDMfmvpk7fDFS07ywRwtiwU97lC8OXLcoidg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DuRPN19MJ25uzTwv2yt/NwlKkk+5aFA6OLnYFEDl2Dk=;
	b=brAtd+CPLLU2FQ9TpWp6qfbT5XP+LZQS12qRis6Z3PZjD47uZ9XTnjv5sFdoHN2SMFRY
	 2FNNUXLf/pSbWu3jAnPKssM7xNKOe4tAdv4GPOT05izVe970nOle+v97OrXsSBdzoQENd
	 +agSyjo9Vnlba4EX+sQn9FxgUj9IROKzcKnDBcRmBEgfUDK9elhm4LdXFq0H+MPgrjQb6
	 bkmchYPr0Edb2b5GwV5Q/SM/NvPaqcblXjMUpUpviwDxvcdDAYA5uFT6UpHhQlTAmtRPi
	 iTJFmCHO2RYA3XPTEQtAEtYRhpkcC79ShuLXbh3FABBgWx8hAj0t3PquyevgpB9cGlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCfiD+7d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0454606A31F
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 21:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0454606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCfiD+7d
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b5b4497e3bso1138731fa.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:58:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797285515; cv=none;
        d=google.com; s=arc-20260327;
        b=ocmlSK4qwKUic4jdLzYogEgcjEGKqeSazSEaTPxg9M3wzk8UIrFXLTRGZHRs4VmyV+
         I8+YpEUNIfFEZupLLwxd01EnkqobF4cZ/86GKCCNEIWTQPNxTH8QZ/FsGkpfEh28TI9j
         WsjA2dYiDH6KE16WDGGvbGGgEs/7Vn8b6V1YibiQVNGG2og43DVZ+mWSEvof35bi4US4
         eDNlSRBH+cCeH+dFzSAmJlV06omkb7KPxkpzyrQZNRqVLr+us5nobUT2BXAgBooE/onG
         UJ9QVV75zH3V1j0GUjRIJAhAmGYe1AAEQtoz1S5OTg2sGafPbrGYvsPj/BsS3XfjAbrR
         NTbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DuRPN19MJ25uzTwv2yt/NwlKkk+5aFA6OLnYFEDl2Dk=;
        fh=/AZON4b4FPU+9CliLVS3wsnEcXYzM6Cf6L3SwT3+e4U=;
        b=YL8PLOijXedwMI1Be6tIgrueJuAZb7SHZibYktA3Vb7D12xPg/oyyZp0cB6btsgqH8
         kEop3k57c4dgGfurF6ARCZ0fPQ6JDa1sYF6ApUCH6Qgixzx2jfef89MwZhouA4P67XUh
         vqJ/pJ1f7oM3HL5dnE7132cMlqhOqf6G+v23wzOFBTEQdluWm1GyhcjifLyqsYrN8Yx1
         dk1AcOhGkNPNBM+++ndmFmYTaAbFJoMnNSm5KCD0S3QI8W1MumZ09fG2GkrL4yklAjLS
         +0QSnZY32oefVZBSYTJyh83A/sLAWvUBP2YHqRn7HygpoEkNlMIlJ9WbHN7JvE7Y8oA3
         6juA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797285515; x=1797890315; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DuRPN19MJ25uzTwv2yt/NwlKkk+5aFA6OLnYFEDl2Dk=;
        b=DCfiD+7dAbbEHlzTvhAkwqUr8dDgB2OcvMLlF+GrxlYE49lC7Dn5fYyWTcNQI4iFnC
         vzzPEhvYX2mZzMkR42lDqw7ZSVzUBg8ok42V74PFulr13f8U9IBoLsNjagPt42WnvXvv
         avm41E9sd4VC+PyzgntUTAUNh8nAubcbQtAZMSgoQU0BYwTSXCUWPVH0w0lD5ikv+pHC
         OmJIRb7Sa6ulevTuTPJcwpPvP/KrkiN+zVX2gKIMmL7LDTuSd0NauYFjUvMmyGXDB5sJ
         xoRIommpiO4oivP1AsPaF0PsaR2koOgvJtjdMGPNQlFOwwHl36zCDNfUujx8S3DQK9Bf
         sLhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285515; x=1797890315;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DuRPN19MJ25uzTwv2yt/NwlKkk+5aFA6OLnYFEDl2Dk=;
        b=Eh12wGtCK49R2F5OGoKWayI0g2mbKgn6B1dhe6kXkXFwbe9DHkvrTEIttGRDR2uWQV
         8kuhPXRsLZinuRfwb25ENp2QhVgvyvyY7L3L/6R5ReEwmfcuEUh8QZHb9tVSuIAKrSSH
         WECbpe5vDM2xm4sslPqNLSxbU8oIlh6NAFKyMqgiBozX0Lggif98bkESaDCL93uFIHVj
         J0ixZORnqp0ZdUkjWTY2unW7aY8c1/L52aswVn/w6j+5EfxdH/Rj8NwKCqcf4TDHq7rP
         VzgfeiXywAMCWiuMGESAA+RZ6+tb03VBq1C5gyuWp+iipGZrptLp8jphMonKRWa4uEFx
         SRBQ==
X-Forwarded-Encrypted: i=1; AL+hErGwbdEU5TJ35sVDjbCxnCSVmxphe4h+IysTKgzbR5rSoqRTDLXSXHbr2ltv0e0XpjHEGKzwy5L7keMZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGO2JT42SDoKfpZCfWJwYwh0/iNAOHoGHsFceW/rtUTuayK1zpd
	yckbcM8Evht6ox5LyIRk/RtWXUlgMR6Ehl8e7cn3DqzIuJE6THTUg4eJX9cfgs7gXN4TVLTw/dO
	NhkJXIQ+T/TlzkVo44tFSNiV986cmaGk=
X-Gm-Gg: AZFdTZcqnoNXCWeK0YT+I1SfpKNG+sD2Umc/qSCxZqMha8RFbJb2yoihw3srMQWiAic
	R8Y1i81k1T629nM6sAyz9AXiCIzWsCG8+A7R1HzhSYLGiAK/ALha+BtGc/B907KTsXVi+ggNtNu
	tr3ox1jLy9Y8woPoK1tRA/vLD+dJ/czFYYG88WSRZpe736MyjDfZm/qtClmKFu5iv7bD87BtbX4
	9hUg/kdzghSQ/reb89SR1SydgdmdxbxyeEdqGtgaE4kfha9hoBeo197SIuDx13X1tLwiqfxIB8o
	KgS0NBo8O9eFFOnbfSDucG0X5pX4endpGbnffx0DAqcCZoflAMDmg+bouZ/xZ3r0WY7eHxwYxBH
	6qA6hXnsCyoC/fM148B5H2DlJW+LwnHuMhc1ROiO+2xXqlsnqjy7oxrnEsVTjDJzvIDhtU5kBcW
	+ZilJj68CAbJtF1/UO5qHeFLqUkOLsfvAWikGMil3G+RIMN+RJ5DBi8/B9xEmT+6p4glNX3oGRo
	g==
X-Received: by 2002:a05:651c:1613:b0:3b0:2469:5b1b with SMTP id
 38308e7fff4ca-3b4c294c61emr20219281fa.15.1797285515099; Mon, 14 Dec 2026
 13:58:35 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-ov7251-strobe-ncont-v4-0-f4562c3cf5b5@gmail.com>
 <20261206-ov7251-strobe-ncont-v4-3-f4562c3cf5b5@gmail.com>
 <179661713395.531324.11436943405336457859.b4-reply@b4> <axZtVMqVskdNNgfd@kekkonen.localdomain>
In-Reply-To: <axZtVMqVskdNNgfd@kekkonen.localdomain>
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 14 Dec 2026 22:58:23 +0100
X-Gm-Features: Aa3M54ofJCsc8viqNjLc1yV5G1Ovy1DTV-c3TplXXC7q8Icc7JUsFmguknH6a2c
Message-ID: <CAPcTEm_yE-YFAn7OoLJ2svnMQTyYmYsWA9o_uzoYMyTBNhH5rg@mail.gmail.com>
Subject: Re: [PATCH v4 3/4] media: dt-bindings: ovti,ov7251: allow clock-noncontinuous
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jacopo Mondi <jacopo@jmondi.org>, Todor Tomov <todor.too@gmail.com>, 
	Daniel Scally <djrscally@gmail.com>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Antoine Pichot <antoine.pichot@gmail.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sakari,

Thanks for explaining. I dropped this patch from v5 after Krzysztof's
comment. If the convention is to list the properties that matter for
the sensor in its own binding, I'm happy to bring it back in the next
version. I'll wait for Krzysztof's take on that.

Thanks,
Robert
