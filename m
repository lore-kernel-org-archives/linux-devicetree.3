Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040227;
	b=NCzwRKrIRSIXSFmByEOJ4rTHiy85DTzuSfC7dmEpse26IvNs/6EmG/tLO9IGvEVYkk6z
	 smnE5cJEWJAb+jWTZ8PKuvoKoB7Irwloo0nAvCdZd0bwsqGWwhX85OOng03fSusse8B9u
	 rhXdJK5b+hQyp8OdFUjYvCsmhLJ5EqXuL2ICQI1CprmEgyEr5f/RfhyOgAlOfMfPf64sH
	 qRTc0RV5C99AgroViGNmDOaaN3b+bICnitOdTSm5VCDRwazTjTuOmZpQsKlNfNbQDMcHW
	 5f67tVJsulfnoK6f63K7B1nrYMCUo508kU20SThLW6wNFENpPWXHQCxVG6DEyCbt2jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040227;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MLI/yt4LXKAccOGKgHQ3bNrySxQ67zXk+4Lm7a4k7QM=;
	b=fLKOmsJsEQ8ystjUVdH9N5Oy2eGxEb57Oeh1prm/fRnWQQUXhGnwafkjLrIG05NGj9rJ
	 jbkG60acb5ulhNQJZ84hBfpn4S3RFMargQAf2Bfj4CptVB/1QbZDpIoQgwe9gt0Zfygu8
	 yBjzmo6if9Utq455C7986PN3BWkfgGo2BLmlXmtaxvqr/biShS5rmgqzEDb9FJqE/i25w
	 tUQff73noMhEuYGsffVHdbCdGe6eJ0hj4LN/exLbzdwZjZKRY7eWqSLHJspjci6w7GlF6
	 JPGQiYq1ZN8dppiXTY0rTwoofS7AvrrhsNa7qCsY6jKERV5Bi2No50AqIOJCnAv12Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAwZC7vG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2657E606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAwZC7vG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EF671F000C1;
	Mon, 30 Nov 2026 12:03:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796040226;
	bh=MLI/yt4LXKAccOGKgHQ3bNrySxQ67zXk+4Lm7a4k7QM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AAwZC7vGBB/pWQ4tVcyuklo6I56ZMj5HnvHTsAOFOqLWa6sAX9yidoSX5/iNM7cXA
	 CDrtjaFmAmg3RSt5VB4niICqiRCauEtQcUsJWqo5EWtFhQ8EjIpqamGxAHY9/KWn7T
	 yYSQDeuSzXSdK/Lj/6kw754ZzbSDOEPIrh3cPZMPn8Ntke1XCh2cjCNb/8XYcXZeO6
	 ND74EKnSBMRXsTX7iJlp6uG7lZZn8Ptb8ojEG87maekJGyoFZYiYIl3gRTbPiW8Z3o
	 l2uff5UQXkEyk6ViUfbl+F5B5NG631yz4MhVFkAwj8Zfc8Ysufz8QOK3xTrC9VN63Q
	 mEJ63dSWQDWbQ==
Message-ID: <sashiko-outbox-241012@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/3] dt-bindings: pwm: amlogic: Add new bindings for
 S6 S7 S7D
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261130-s6-s7-pwm-v5-1-396935d2987d@amlogic.com>
References: <20261130-s6-s7-pwm-v5-0-396935d2987d@amlogic.com>
 <20261130-s6-s7-pwm-v5-1-396935d2987d@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 12:03:45 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: pwm: amlogic: redundant word bindings in commit
  subject
--

commit dfd5b3c8f6eeae60e09dfad68b56e38e4b4aec0d
Author: Junyi Zhao <junyi.zhao@amlogic.com>

dt-bindings: pwm: amlogic: Add new bindings for S6 S7 S7D

This commit adds Amlogic S6, S7, and S7D PWM compatible strings and clock
constraints to the Amlogic PWM device tree binding schema.

> dt-bindings: pwm: amlogic: Add new bindings for S6 S7 S7D

[Severity: Low]
This isn't a bug, but the dt-bindings: prefix already states that the patch
adds a binding, so repeating "bindings" in the subject line is redundant
(for example, "dt-bindings: pwm: amlogic: Add S6, S7 and S7D PWM").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-s6-s7-pwm-=
v5-0-396935d2987d@amlogic.com?part=3D1
