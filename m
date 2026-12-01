Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121560;
	b=PzNLB0UsoZk7HfF3P9+IHI39KbcVq5hQx6USdUoX+LmbgzV4D/tOr2hsp/sLCIhvQ5J1
	 i4o9FzaAPOr004h1/4En9Vn0ERgkTJj7agq+mnQKha8jd/Qs87nVY6tvgXGVOJUFNzx0w
	 n+HKJbOybP5069xpmQhK1Ydumbn2gtsGwHezxiVVkWm3vUJ7Soo3TOLlluBD9sF/oOKUe
	 8gP7kLFPsKjd3vQqGHF1v99oQhOPrsS+QoO2fjWfDegJJtA++c7m/OOutNzaeOIKM3sXh
	 OcbmHN/He4lMCZibiesz4A00g3y2m0+ymvZ1HEJ8YD9AHR/3LkDe0Ozjeogb2On3asQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+fRLOtQ3wLXM1V7tk87ukC3IT60C7xfeRSOGJSivk7E=;
	b=vH2OGru6ksRr4SthLjWuJqsxqDO7lSIEd6fK7tiikmGun30bvGZJEO4mn3X0s6tMnAOG
	 VvxeCwOAu8bxCRXHTLk7mdSpwjzt+zQ4r6vBmNqDKOn/zyLQVJbYYzQ5F9ciaM21NcBfO
	 WScXEbRCQKrJJJeNOyI3UZJjtB+XaREDoJUgQXYfzPLYvYFGBRMvwLv2kPWT6MgIBu5Nn
	 unhalrXSDraFiJzo2wNN0WAK4rys+5v7uBlQ+KkY3gH+G7T7XY/9kR2VVfiJwk9+0jcPP
	 yoG8Mex2BgIC5c4Ion33Fyq/JX/MIKtZ0nqi09a50mxHJgQeRVSZw5mRUZMTjPOyGXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JrWVuY/i";
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D345606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 10:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D345606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JrWVuY/i
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-98301b325c4so3394192241.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 02:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796121559; x=1796726359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+fRLOtQ3wLXM1V7tk87ukC3IT60C7xfeRSOGJSivk7E=;
        b=JrWVuY/ilXFFC8lwKOtRp4zaK0DGolQITclPUrGUiXU760QW/oObhPYuNuJhW+rMYI
         vA/mrQ27zHamL/ysM8IQwqShV9xiQ2MIZbdJ9wY+RJMSlj394+Ec5g/0gO982J6sYL9P
         G0I4yUU+gtorP/a9dghokRhp303BaPfEe+OwhnzI3TrAN8q24Yctm5ck/L6AkaIKOsoF
         JRpE3pVncVLYhgvYp2SEmahd0/r+tyZ57kQ5ByzgAUnwYDAuhmykMZg2dPRQbY1fI+0M
         A2eOVO7uz7Mr3Z1YKkZFAs1RcexF+mMoKUFv1SBAloVi9M4dUz1zcKx9CTcXXQQNCJQZ
         Q+Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121559; x=1796726359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+fRLOtQ3wLXM1V7tk87ukC3IT60C7xfeRSOGJSivk7E=;
        b=pl4BMRlYxmRkuMHktfdka5NlZQATpVZIukgq69EJ8cLdo/kew406cWecW9pOfuP+Qw
         xhv7GuB39tS+S81soMlEn3dbxGHreYNclll9OHIHjed0e4VXyJbdI3IKNEwSJ27UESch
         f/t1YETrbEXYkJ9dcQiYTEkXS1DNxwl52rQW/Y1ltZ+ZwG9PoSPPYWki/qK3rMTQe9Bl
         mnqW7nn7nYRbOfDctGGIoCHAT7X7E01w860SI8uNwdG1LcUi2hJaFnHuvUJ1AyDwoiZy
         WtgEICypVPinLBg6Fd+LOKe34tTVOJErI3a+9uav/x1rqHUUYnvfcTcstmm2s4LB4FS2
         xW2w==
X-Forwarded-Encrypted: i=1; AL+hErF0xCsIJP+04XkhTGDyeShuW6gHeCdftcOvX0YtsEJWg1yrprTaOdpnyYRMk0fyhxgxoKAKfr8013Wm@vger.kernel.org
X-Gm-Message-State: APuU4Z+759NA8tvAwHOpB7M23RTIs00glkCfij1fqTIIBwpUodxLZk6s
	N+ucbt99BN3TUbMFp3tCRNUPzKeV0SUrc4EPXjFnFpMTgv0RuQXNXxsX
X-Gm-Gg: AZFdTZezBBuJHVZNkRGpvMDSiDhcR/rF5/BQXqsvRj0ntSNXEOshbju1MReKwfCsqDW
	EmaxRSAk8+g3rexYgJt3n+AftTYoz2v47UAYxETsnCJxAcQStmx+EcaO1OkyHJCwTbvIbsxxUG6
	iRKm7WhsFfJm3jUa5wE36GCyobrWWlUi24+jz18LFyURiEWOMEAyuivNI4dmYStn0H2JzRk+/jK
	cr65xzLee4Zr6LfEug4Oh3odaviR3hIJb6VGMzToJLdxbGCAm17MNIMENNrIhT7bD0169A/3i1S
	nuKauXUy6LWUCDg6CAn6bXvYZw6QMUqllZz2ovQRgESxp5kM9AOIrAThrHuL9RKP1hSootT1suV
	HI0pgtm3s9+QJYrqPViajYDtQdJyMl9eun+g2H2jIxEB/Qlqyd1zrE/t+qlK7DF7XUN3PzB0vT6
	hji0hHCZAifreh3r1LM6dHRKEGcSa/44f7PxG5s8E6mcDxCiHgOI9XBUk6/BW2xshzSCRtAdHJF
	sOdlLJ44VKNOHY/zfVNEtwi2WJL2rr1lNoIw5mJLaPFAAYtsv46podxirN8l1rsvpii1G32jhtv
	Rn7dF4b7NJtupFd085Q08GpJSA4ipXX0j4tFUh+2D2qnIU4Fc2feo8Ge93AWhUXnftGCXVdO/z5
	Py0k9P4FvMLGytFUOK+Rf0+1n0Y6Mrw0kvuSwWbQmP2YFohUcYqfLBOpUy6bc4KN1+sZgtA==
X-Received: by 2002:a05:6102:3f13:b0:7c8:18a2:f769 with SMTP id ada2fe7eead31-7d71e3723aamr22652171137.0.1796121559152;
        Tue, 01 Dec 2026 02:39:19 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:e1d2:86ee:e41b:f19e])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6df8a28dsm37815863241.4.2026.12.01.02.39.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:39:18 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Andre Przywara <andre.przywara@arm.com>
Cc: linux-serial@vger.kernel.org,
	gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Conor Dooley <conor.dooley@microchip.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	ilpo.jarvinen@linux.intel.com,
	Enzo Adriano <enzo.adriano.code@gmail.com>
Subject: Re: [PATCH v2 3/4] dt-bindings: serial: snps-dw-apb-uart: Add Allwinner A733
Date: Tue,  1 Dec 2026 07:38:54 -0300
Message-ID: <20261201103854.14229-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <e4b340e0-b5ff-4612-9677-eac1e24a494e@arm.com>
References: <cover.1792439398.git.vinicius.eduardo.pedrosa@gmail.com> <09f3a181436e6f19317224e583c2fdaa787797d7.1792439398.git.vinicius.eduardo.pedrosa@gmail.com> <414bbb7a-1018-41ac-a580-cd41708c6a78@arm.com> <20261021175822.318717-1-vinicius.eduardo.pedrosa@gmail.com> <e4b340e0-b5ff-4612-9677-eac1e24a494e@arm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Andre,

On Mon, 30 Nov 2026, Andre Przywara wrote:

> Thanks for that, looks simple enough. Now I'd just be interested what's
> your use case here? Are you driving something through the serial port
> that needs some runtime adjustment? Because normally I'd expect the
> serial setup to be done first, while no transfers occur, and then never
> change later again?

My use case is the serial login console on the Cubie A7Z during mainline
bring-up. I wasn't trying to support an application that keeps changing
the serial settings.

I found the problem on a normal boot. The console stopped handling
interrupts after the first userspace termios change, before I got a
login prompt. That was the false DLF detection: 0xc0 is UART_485_CTL on
the A733 and its readback was taken as a DLF. It replaced the BUSY-safe
divisor hook, and the IER restore ended up writing DLH.

The clock gating is a separate issue. The A733 DT provides only the UART
bus clock, and set_termios gates it around clk_set_rate, which can cut a
character if TX is still active. With the CLOCAL test, five runs were
corrupted without SKIP_SET_RATE and five were clean with it. The test
forces termios changes during TX on purpose, and I haven't measured the
corruption on a normal boot.

> Just want to assess the urgency of those fixes.

Only the stall hit me in normal use, and it broke the login console.
The corruption I only have under stress.

I agree the A733 binding shouldn't wait for the driver fixes. I'll
retest the remaining patches on the current tty-next, with James's
divisor fix applied, before posting the next revision.

Thanks for reviewing the binding.

Vinicius
