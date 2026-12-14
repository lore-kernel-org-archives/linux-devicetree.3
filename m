Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243063;
	b=oA7bcT5r0odfXIGcT9nNJvAKxYAnQQjsOGDzG+UvQ1tg2t5ZXtK8ZgISBKeczxee1GOc
	 sGN+LajrtilM/9mxi9LIsZn47f35lTWPnzL9//LuL4K2xxrsWlrKL+JhtwqCdyFPZG/uM
	 fv6Rxrv8BGwzjgokIT/UoLWBcmHBQtSrbI3IxmwUDeIaYSPvD3ApgO4XafEljE2aUv7Mb
	 m/cgTBUFHOKpw18vQsU9E6I9xwGgjhNhvUGtz5vvWRCba0Q8JX8I61TY9kNDC4mvi7Nqg
	 CKbAi9KYptN9cbgYH25TJ1SO4TqIXXQPN8PKAKC+i0i16oqoDcj3fNsDXUDp1Eap6tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243063;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IwnVqKO5Ci7KHLKDIUDgDM1t9w0QQxu/QnBRvi4Cggw=;
	b=grSlBm66oT8byBqOIGTXfw5buEUV2fWiEBnE3C7laPE32aZZL/sZOphRjU/HKocTs2I+
	 QCCiyn0NjEzOgrJRMOmizC/CDa2f9cTDjJ+JFM1ALoSDGH33F0T17qL0lc68TMWko8kox
	 dW8krt4F0wKcV87wY1JBCFqkU3IfgrOZqSyjCZlF+g6PBF4PrQQltzJNCMwLAZTQNbyIY
	 If/2ct1QPsy0irSWIIkr7a5kCngAKQ4VKZI/v/OajbMTlULqKJavmzn1hiBXanjgVqLKi
	 ZpX+1PxcEBKSVIJIaoRjclNXNDxAL2OTo5MwT23yajbAQ4wli19c6JKGtaA5Sz9U1yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6ykYlkC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCD6606A338
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6ykYlkC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4A5D1F00936;
	Mon, 14 Dec 2026 10:11:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243063;
	bh=IwnVqKO5Ci7KHLKDIUDgDM1t9w0QQxu/QnBRvi4Cggw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S6ykYlkC1SiUzZGcm1gbfP4PdwkBLOmrJ5Dvl0VkhA/JQPN2QdbkO/sBG0HFz1kCv
	 CxMXbac35SkKKrXpZPtEIHy6a/pv4xU1HdL4CPMUOGalCWAm4ZmoSVb+2x5ZW8SY4i
	 kOCJgb1wz5tmQjGewYNgLNziid0ODN37ElVNiHhn0jmSe4Si0Cfah/s8mMRk2XSLrs
	 4SSTjRzJcuiN+yyEAklKS5o5QiHtaSlEeaaUrW3ceELN8yFfDtiYO8/riZqxtHffMz
	 3qyr9R8JtJcOxO/hJKI8nEePe1LdB78kbRlOXA4+kGaWURScsXSDpsCz4WyicWJw3p
	 2gGca4hpj3kOA==
Message-ID: <sashiko-outbox-268269@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v3 6/6] arm64: dts: qcom: sm8250-hdk: Add PM8150b
 LEDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "ShiTou Hong" <redstone.dcity@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214100225.2115624-7-dc_redstone@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
 <20261214100225.2115624-7-dc_redstone@outlook.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:11:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: Author and Signed-off-by email address
  mismatch
--

commit 5a2a860ff1d451a662a3782242d8eebfaded06a8
Author: ShiTou Hong <redstone.dcity@gmail.com>

> arm64: dts: qcom: sm8250-hdk: Add PM8150b LEDs
>
> There are 2 LEDs controlled by PM8150b on sm8250-hdk
> which are not added in the dts file.
> The LED1 is for heartbeat indicator,
> the LED2 is for wifi activity.
>
> Enable the LED controller of PM8150b,
> add the LED nodes with proper triggers into it.
>
> Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>

[Severity: High]
Should the Author email address (redstone.dcity@gmail.com) and the
Signed-off-by email address (dc_redstone@outlook.com) match?

Kernel patch submission rules expect the From/Author address and the
author's Signed-off-by address to be the same, and checkpatch warns when
they differ.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214100225.2115=
624-1-dc_redstone@outlook.com?part=3D6
