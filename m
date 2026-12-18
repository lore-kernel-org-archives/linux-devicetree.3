Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580681;
	b=Gkn0ujGm22SRyk2mqv76tAky5jk/bKo98tfCapEORTaE2XR9mqy0X+j3RKS6FDRakDMg
	 /A0h3oIiv0Hl8DicHAKGW+d8sEzkmb1lZ+c4Y5EKWk5EWm/wGbit+e/nYnAa1XlmIc68q
	 jiLVwsm9Kodjb9jGeAqOe5Ld1VEIT59ATw1QSbXY6ECJnIZQK+dqLcYhdXC2CNEeVPkaN
	 WrLW5f59g6/uOV2MLHFkQad5eMEzLunCJDQzBB7KQ+ljkWc7nWNXJRICaB2lKooG7kdlr
	 qITTLD/xL9F9F81I+8HcshNoLDqc8cucNivIiMx0rqhjprqh7dJYtqy3DHXfBHvu37g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580681;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=LD6aYDinEf6MqN59LkUELe7i7Ld9TR4DS5VMGPhHdak=;
	b=gSye/wx7qlFM+1ud4AFXaFMPgY+lmEylEpw2iR19J4Mo38vqagBEgBkPhTcL51LQB4vb
	 4LbjvjjjB1knqqtDk/WHETUUC//QksW3anEW6deRljPpwCOqTE8S8DtTnTEescymuX6pm
	 zMCmSfIB6t59pTIcl9XIfucncH6++Ozj3yymCf8FOT3Fh8zIhzS2m2fmFFGcdqBy++AQF
	 WD/1IZbXys0qRVd5gtA3NTDRxKK4Jcjkk3qaBKvhqpS+py9rNp59DfZzoghjHrLxFwuB0
	 FgCWB+VKPEjT+kjBeil58ULfQfYXSo+qnUZd+vusQ+U0Dif65XoyQylMBa7UTgW12CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=M4Xxk3AT;
	arc=none smtp.remote-ip=109.224.244.121
Received: from mail-244121.protonmail.ch (mail-244121.protonmail.ch [109.224.244.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60C0606A331
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D60C0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=M4Xxk3AT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797580678; x=1797839878;
	bh=LD6aYDinEf6MqN59LkUELe7i7Ld9TR4DS5VMGPhHdak=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=M4Xxk3ATudDzegRK05k6SZgGJHugFrG5+uFLSSYDucWy5lgSsoMljAyMA/EQ1eszl
	 U+/ylSQxZ9NgUAoN0yS1i3r/d3JzNxXSGQ2EAWdmNEJdROE/3qKfPFDe1h0LNOEJvl
	 Uh2GACJEhZ9abrAf6TpNBSC/XebEViFRAbsyKqdh879EztlnbWZ0a9E6T+6HyYsLQ7
	 vCzBvUhmE4G28ox+khshrXpQTvG8u/+9pNp93HnXUZ7dFqN3GsxqNjNgHmKda45po4
	 5K526+67J9GZLyC21Ft/P/iAbWpCE++KKaXwNTxAwnp+z14tXgbfrwe4IeSWmPF9ZA
	 cuN7yQOKrbtLA==
Date: Fri, 18 Dec 2026 07:57:55 +0000
To: jimmie.lin@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 2/6] dt-bindings: watchdog: mediatek,mtk-wdt: add MT6835
Message-ID: <dhHmoLFjapmhQ9HW9YvTPWCKTGpjKVBtBVTDV21s-fy2tAmNwUG9c3rDXclkPHh2hXDNsHS88hCIpZ55FWvcekaz1SBKc4lk4mXY6ru1gZw=@protonmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-2-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com> <20261218-b4-mt6835-minimal-v1-2-3020a777e8e6@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 98321d140986cc1af2c86b703ca2a666d4e7dfb0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Friday, December 18th, 2026 at 7:02 AM, Haipeng Lin via B4 Relay <devnul=
l+jimmie.lin.gmail.com@kernel.org> wrote:

> From: Haipeng Lin <jimmie.lin@gmail.com>
>
> Add a standalone compatible string for the MediaTek MT6835 (Dimensity
> 6300) TOPRGU watchdog.
>
> MediaTek's downstream kernel does not define a TOPRGU reset table for
> MT6835, so we do not fall back to mediatek,mt6589-wdt because that
> compatible implies MT6589's TOPRGU reset lines.
>
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---

Reviewed-by: Roman Vivchar <rva333@protonmail.com>
