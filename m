Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797613946;
	b=HpSt+kdrK8IT2e4mFcxuS7zHi+8oGARypPrmkRRFh5/oT5LgmNCKQkbpo/5tMWgOLfwn
	 4t5pQODFXfiOzWiK/dB5i+wfdu3SpDltLIIiqBNf9hjyDMXh08EZP/FmZgDCgzTYBfDn2
	 KqLd/XiWd7VKR2UQVyRROT4zVh8MvJjdxl6cIeCVZ1ngziXnhh88Qf99GUtwIgSTwD1fR
	 Pmg2gGnY1qzMPQHL4U/O5WASsLHAeCp1RZ+15TKHlBnxww4HFJXa5MRgiru/toz0RGFLC
	 k8DFYN/0vPE4Ll5TybK8Dt2q10VHCWBmTr7agw1c/+R4ehakenWxFsYAbQGyuwSH0lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=vMX740IWMERwmQ1prcB/0V8JdsQdAUFnPvqZu3QZ0gc=;
	b=viQ1QbhvUy+UWosaiSWoAxbOjN68kWQDFWSYhUN+95HfsVgnIgS6yIjP2dYzdWzshR+h
	 v1+fBqJdosxLSjUvJtFMs+moejICrHGj3pWOV1Jf+qk6YZ8l7aCGzo+u/JF03DbtvvrMg
	 TsmocLtLJl0NqoAOpui6QAwmHRc/QDvdZ5RCBM+U98I9V7mcUhQPIZJWiM64Di1uYxwKu
	 9oQP3O+akgvZojnxfg9d0g1CiwH5cn5eokBqF24UO2oi6pUK/GC3DuLVQTqf2XmaB9cYE
	 /iKZjApbtcPV5ctQWpgNA9ZH2hr+JUrTjuFagruSnC4xr2VLYz1M4+G5Wp9fCNaxKxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMzwGd2E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D2C606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 17:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D2C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMzwGd2E
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3bd18f1513fso7268351fa.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:12:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797613945; cv=none;
        d=google.com; s=arc-20260327;
        b=BexblXjoTijhh2fdzX0/F4M+lUX6aiXsJiVMu//vWCxEncAddmj2I9AN3/7N/D64lm
         ms5VPntdxkokQ+Ai0/twGXtgU+rr43GkVsk93W0UXrQg8sg+oMsRq0xNwNnQPEyeOwSz
         rAZIEJ2shnckRxudOydLnepo+qbBQtgMRHtxBVLMHuJapFgnAS1GcAxEE4DBVNLdGNEo
         oZ6WdmlCxtWrGLEQTh3YYlPb9CZRQDIzO1NYYCorVdOSfjH+fIuFA417QkPKbv/KCMKQ
         wMh5p4PEsk/Hj/Ho6jH4BLY1t0lrfUFcN9DCXkGcMfUnl6yqM1VPmbcVAa64hZcRAV9y
         FQEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=vMX740IWMERwmQ1prcB/0V8JdsQdAUFnPvqZu3QZ0gc=;
        fh=RE4IdeoK3K5mNkXKnK8/6k+Gp6rPECKbYewZMSaQGmU=;
        b=BO5DsFX50pP/3Ybp0jYGIfuAsb1xmtQny0hTKxNYTTsRIxgT2iZhp5I7mrXrN/di4k
         DMafVjx+qL2SXPAN265HGHJ13DcS8mGfNsGYrEPhAHQeBI0/o+MrJTFY5rylJ04vcbZe
         NgMtdQXhOt2QWhYhGgH08Ouwg6Dssx9nNFzvwVofI6D07vWDoE/6eKI/nMKq/YRh2ZfM
         RcSpTsHJa51RIyEbnxNhI4jUEVXWARzAGOBJB66g5h1+fq9tKLhOR+R64jLovSgxoZID
         rrTdcXISvpU4PlkLFNjGWY61Ozr/yveI7A8xK6Vmr44Be+cXstJ/XJ9AgDMLCl0v9uh9
         1SBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797613945; x=1798218745; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vMX740IWMERwmQ1prcB/0V8JdsQdAUFnPvqZu3QZ0gc=;
        b=PMzwGd2ExOYr1MWNX778AektmJu/rFLyZKETOHSk+57oCr6I1k/y98wSVTIG+Dwomg
         s8B6HIp4HPwE0Ay/moNMH6hMYWNledyq38O3ZkAb1Dim0bbTnQr6jg+1cXnc4ZHx7Z/S
         oGi5QtUohhIwfAFrfmU9nIyWgAiuFLGfbx1+2m3wxFynilavoQSLkNPAOi+1TW0mTrRX
         z6BFjgSw6DDWLvXytItfcqic39jHirjKFqIjojE7prAxM6/8ZoNi7UnsUNLESfFbNAzF
         q0E1PUYHwwWs1NmPzRNpWIE1hx3/o7Ed2Ja2Z5eVjL7/3m6+QW+nnkAg3KheHV7K/UJ5
         AOnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613945; x=1798218745;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vMX740IWMERwmQ1prcB/0V8JdsQdAUFnPvqZu3QZ0gc=;
        b=G0JS8o9kPyVd+N5ShgAEj5vV2NJ8W8jOyxYCMFPOea//TeLUBVYcR3dPfPail+h2qF
         tQ3n55iSTtNLWlgXwtsB9lj39Aje41k9kCMKrb9fF2uSV25g4riZAQxdlRo4X0ZNpdL5
         LTvCXdHaRAewVF4HYvYF6Y3ywdjg/ldlDFlmeupB7o1b4C8D5NiLeZ+6KSw0eaa3SeIi
         XgBUID0xQKgRwsvgTs/7lJ122KDRDQx4LJFZSbuVhofVC41rZmm2AdMBoog7vM9BFrAm
         YkL+afM0FDMZYeErMYu2kQi78yDyUMcG3KBNANSL+7RdL+h3l16YXMrwsWeYE1KKUUd8
         lI1g==
X-Forwarded-Encrypted: i=1; AL+hErHCFqxwnTSC2eqftUj+yGnB0FeqLYhcZIll0+1cfVpYpqQbwh6F5ZZ73Soz5I+6RdfGkwdd6FijyPTE@vger.kernel.org
X-Gm-Message-State: AB4q+uGvdMIQluhD7QhXOxPS/tjyUL6STZMNzhri9/ROZ1kpIrHj3Peo
	R/wk7Py5at2911E1G4XE9nKplGyWcnM3cyZYrQFbAJZd/nei0mdq0znZToJZ6ZieSc4lN2E3kET
	Wxei0Z2mgk58StKpfkd4D8xrip22qlQs=
X-Gm-Gg: AZFdTZdvyV3IPyLo6TOh48q97Ix7fmhPPEnj1b93wNncOdisiyB/5dpQ53MZOeBCwba
	I6L8o0TPIsckGre0rlbCxg1aFUDdDVJ+LUL8FjPAi+kQkkRaQ5bIpJrqdbANg7w0nAnO2ajAOe5
	Pl3xatXnll7hKx8610NlzePcojOYx1MhhiDQtvF2aPjBwJzK2qBqwC31qF53bvalIEE60/9opi6
	HIbwukq4D4fJyYiP51n9OiJCAYl8YUJiHZbqIGnQPwzRrjwH0Tay8+lRZF76HbXx7g5rSp5pmWC
	uskP3qDy89xp03JxnzW+ujs61gNTDuAt5XxPUQmYWhi/DB6t5XkXsVkVMHAXmHHIjD/Jm1ox/5r
	NEL1esVZKS3PYTJ4ivIOcKZh8CMJluXD+kav8+DKTFzUGdz8nfTzWrq9oXuIN4GG9c1izIJxLi2
	sL6ZP27UHjUAMjjhbYjSfXIdjKxh1gf6Yx
X-Received: by 2002:a05:6512:ba1:b0:5c3:8fd0:4b08 with SMTP id
 2adb3069b0e04-5c55ad8cfb2mr1523714e87.53.1797613944456; Fri, 18 Dec 2026
 09:12:24 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 09:12:23 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: pengshun2007@gmail.com
Date: Fri, 18 Dec 2026 09:12:23 -0800
X-Gm-Features: Aa3M54ryvfS2ZUvmydNns-r_6YbSAOKuxxcFAhszYWt_g1Bm1TDg6Fdq-_7nhxc
Message-ID: <CAAYdFTec8kG5MPD_MsJbkQECGLb8Pc8HqJXptNT3g1jHCMxi_g@mail.gmail.com>
Subject: Re: [PATCH can-next v2 0/4] Add support for the SpacemiT K1 CAN0 controller
To: Liu Changjie <liucj1228@outlook.com>
Cc: mkl@pengutronix.de, mailhol@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, linux-can@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	spacemit@lists.linux.dev, linux-riscv@lists.infradead.org, dlan@kernel.org, 
	frederic.mahe@cirad.fr
Content-Type: text/plain; charset="UTF-8"

Hi Changjie,

Thanks for the K1 series! I tried the FlexCAN driver from Marc's
flexcan-spacemit branch (3e4f6134a287) on a K3 BS01DCMA. It built
unchanged against the vendor 6.18.3 kernel. All five AP controllers
passed internal loopback tests with Classical CAN and CAN FD, with
and without BRS. I don't have access to an external bus.

I've drafted the K3 binding and DTS patches using spacemit,k1-flexcan
as a fallback. Is anyone else working on this? I'd like to send the
patches once I finish testing.

One thing I couldn't find in the K3 manual is what INT1 does. It lists
both INT0 and INT1 for each controller, but the BSP only uses INT0.
Do you know which events go to INT1, or where that's documented?

Thanks,
Peng Shun

I used Codex to help with testing and patch preparation.

K1 series:
https://lore.kernel.org/r/CH5PR19MB997156F41FAD95AC9CE2D38588AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com
