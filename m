Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797947676;
	b=JlvGfqxjNAHzAOFFPMIx235cXsiOaWbCo2L9/FaO/3+nwJVS6nAABDTCWPT9H8qiXIkj
	 GqcRBsdGU1NPaYu5sL18/ModkEsqLaE5WuNLs5D6TpFGt6LZXEGi6qnu8ZiDqii6FtxZW
	 2I0zkXChQeqLywH5Lh3RHpEgF1E+4xPiLvkIb1MwZw+1YoX3eQ9r1pOKv38GtCfsx8tIg
	 z2UiPZAeoGwc5qXHWFjpyY+qSdG7jxameyneZSlkrjCRMsIdgxP8OydXINjiiwUrRGZAd
	 184Tz89yVhrT9w8I8vfhZHIoogIeQKKbYa2Zq7y2z13aq8sLq7fGLZ2lvmoQhY/bOdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EU09sa/8W3/2JbAujTJdnT4+fO6+BtNJkf2fKKtKWw4=;
	b=5rNPqyMnOlriSfhpb3puR55rF8E+Uu6tAYsIwc+spRRVRMZeBbGWUxpsBGi4MdgIf3HB
	 K8Aj3yz37FgURb9iuhctcKSt5N/0yn3eZzXaP69RjVfQUfr4X2MEpc2bT+9i3C3MLRllz
	 idsmHMx2SU+ABQZEwdRWaCWwFJ9tamWLHOx+s5tsUMqkPMKfFG93AkBrlGosnYKGQztEc
	 Cr38Ik85D9zb1rNkRlHWYGs+vRjHV9PXIkRWPnsGHVyhm/igt+9I70BaCZAjntKY7tsz/
	 0vdTyamujOOmXQdUAQGTz9JBwm3SVBnBAcXfLUwYG7K9+1iywre+Vwj1UJKARVYTz2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOczEaGW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678DD606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 678DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOczEaGW
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3bc6a51ef9cso6916841fa.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 05:54:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797947675; cv=none;
        d=google.com; s=arc-20260327;
        b=JlNv9xCoVY1YKF281IExJkIOClM9vfvIQZL1nf2QCtiplZ3tdssrzTWGMzOvFhVm/l
         mKwz75pNxtXC0bBkpRKHAe6d17NyhhL+SI8i5nIcdlxEjymtymUZPyMtL/o0kua7T4SN
         9V9rweWBJ9rcR16eIMr7h+JKbSgbPlvjZR3YvFw3aqwkcRoAtYrH8W+zpn/10B1Ri3TR
         y1+rk9Af5Rc3np0VaXEolufMi7+A+BZn90MciyhN3vyE17UZSZXKAWfW6VoQZ42FNo4N
         tKEk74YoPlmYEnPdOaSYduoa9T6FgcRm88NwKOeq4kUzuNMU2PpGJ+rabxHqj8Jk0oI1
         du8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EU09sa/8W3/2JbAujTJdnT4+fO6+BtNJkf2fKKtKWw4=;
        fh=RrXeI5159YvFjxBaxmUT9oM7pvsSzWLRA1tJRKlYFns=;
        b=ibl8JfxkFDpWaIhKmiceN72rfAP0/8OdMZH6s6V2HHnV4jk85YIMQ+XUbBUcouSp77
         fk/h2FDtTB0ts2mtaJVG+qJ22nQE6000DrUBecE9cK627i6ysQiXrCVrbtFVwF/4aC2y
         DCer1jgiGjq88zYi2wPm3s+bB3G4D0deaJSCVYH9ZXEvmSUVUD3itQXvutwS/WNsWoRX
         mutbiNlWbnv8XH2HbJvaneMasp2j0/xGutE1b9AmFJLrgPaVmCT9lUs0HKTUYDWT38Ib
         9VzOqRZ4bS/anEwAOW90LR/G3B9mdZgbj9VC9YpJvs1BTRRzskTphGl4DYU/1bauIE6l
         ytHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947675; x=1798552475; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EU09sa/8W3/2JbAujTJdnT4+fO6+BtNJkf2fKKtKWw4=;
        b=XOczEaGWzfElYUbRF0DNQpdvs30XVYv+f3jFlYSDkaIgDT7VKuqJ0xdD1UWldH8VKT
         J7Nn11vcRWWxAtcQxKfNoNeCnb6AUWuWpnga075Wmm/ozvLVNus3gmp/L6f9ISz6B4PM
         UbYThQMMjUAJCztcaDsnFKOWWQqpZpgMEdaqcS6/Z16FSdWHQ6xG+vei2icW6zU/6VTn
         7zQ1Ra0KS9tsWw8UBm1GSzQIC9P34hKUsIYsXEjBegE4brTvqfLf7Xe4O3rPxNjpCZax
         vA5O+ndOlBjEp4t/8kab8NUtFWJ29ldMv/7fvcUCcnxmq1viTgnpayukSRnl5JnI4/a8
         IBLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947675; x=1798552475;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EU09sa/8W3/2JbAujTJdnT4+fO6+BtNJkf2fKKtKWw4=;
        b=EIR8/LiI2QtnVqGZ80kPlKnLsrUlt0gbPDUqhwaj56oML8O9nuey4Fjkizd8ePbl3+
         Cjfw01xiymmcoZ2Wowuon84nStvxTYfeflChZVxlu/7+V674vayB93z37pOx+4dYxMIU
         O2m2n4NHVutC2lJlJVDeDnbLog7EIYbRCGL+kMLl8QI4/CWQ6iZ9+OPsEoMU6oViNWxC
         tuiZbep1jPqZAd/5G3K5sNk7T+ic7wp9TKsHzAin7SBUyoVL529j+r5zNt50RAuNToDT
         xTaCYyuZagxSADh4Kj7kCB66fT3uDFySXoMQDqZEetqn2SnPfPxg5g9PCV9J1NK7HJAi
         m3Fg==
X-Forwarded-Encrypted: i=1; AL+hErEHc4uqG+afw2cWfYsygZgoFg730G1o+GU+hz0QPhK1WNudQFz8K82vGlepzls6x8XBvTCeOsGA15JP@vger.kernel.org
X-Gm-Message-State: AB4q+uGfn7YetNLDE5N1Mo9IztgWFvGZy0GwhY2CfMD3kLPcnxinkPF8
	LNd/j74ahxtJ9EHRmJ++Z1sNAoB7gdF+k7dnX+b8ny0WlghIwRMuhWIqhcK+I45GtIrk91ozwxq
	h6eIWzp31D/O5ZzzxkL3x3/Ifn9taBLY=
X-Gm-Gg: AZFdTZdZAB7CN40oR65+jfObAoJgw9bd1LS5ttEEdqRvigS2B7H0EkLufzdQEUWnn1g
	1yepbC2SsU6GBRMEJL2nCYYn+9OAkzYCzbvfooRlMT3Rlve2sRqUfj5h8AJpnuOpMXDSL0P5v6m
	4Ns00fXd9egeBAvGZiD76K5QYiKwlPw2GhpylBaIQ/NtHIhkGGamF/JV0rl4uJFfi9Cceqyiq9a
	lvIHrzFixMBU7fglNCxvuqp+uzZHL08njGsblv9bVhF2hnZhL+s8Db6wP/2lmZ1z3qFKYZk5dPI
	EYint0URegA5HN6QpB9kadQKZjmhcg+QOAef7+ia+DglDieB7mqFlTm0qrdSTLazwFRty8/cRnf
	FwRG7sCkFVjsK+PtI3K/XgELz2kUc6u+zeUDB7SR4vBL2vMdmmCY30qFlFKZyT2/3IQN1RaavqT
	VGi7ndbsUl0B5Zlbgu
X-Received: by 2002:a05:6512:10c8:b0:5c5:51ef:2872 with SMTP id
 2adb3069b0e04-5c5a3d2c3b7mr580101e87.55.1797947674343; Tue, 22 Dec 2026
 05:54:34 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
 <20261221-k3-flexcan-v2-3-1fbf9acd43e6@gmail.com> <20261221105315-GKA342804@kernel.org>
 <CAAYdFTckfJZfJuduRduNd+iZ9qB9ePZc+XvSVQDFKFiJkGe-AQ@mail.gmail.com>
 <20261221-orthodox-stirring-mammoth-e0e648-mkl@pengutronix.de>
 <CAAYdFTeMwBXj0Fz23qZNv8kDfGKMGR-tZLa03og=_2WzsVe-KQ@mail.gmail.com> <CH5PR19MB997156F10BCC7DE10DF2E818CEAC58A@CH5PR19MB997156.namprd19.prod.outlook.com>
In-Reply-To: <CH5PR19MB997156F10BCC7DE10DF2E818CEAC58A@CH5PR19MB997156.namprd19.prod.outlook.com>
From: shun peng <pengshun2007@gmail.com>
Date: Tue, 22 Dec 2026 21:53:57 +0800
X-Gm-Features: Aa3M54qwfBuKAjhhk7KTdQVk8Bo_bFjgBYnv1LYePaAG7os35KY59w0M3pdfop4
Message-ID: <CAAYdFTfyueOpeY5weYVDn+EMztAr5Gio4NO3jRkQjZbcaFfSLA@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP CAN controllers
To: Liu Changjie <liucj1228@outlook.com>
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, Yixun Lan <dlan@kernel.org>, 
	Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Changjie,

Thanks a lot for repeating the tests on a real bus!

This matches what I observed on K3 with the FlexCAN TIMER.
It's really helpful, especially since I only have remote access
to the board. I'll drop fsl,clk-source from the K3 DTS in v3.

Thanks also for clarifying the IRQ situation on K1. I'd be happy
to share my test code if you ever look into IRQ 17.

Best regards,
Peng Shun
