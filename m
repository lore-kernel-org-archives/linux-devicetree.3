Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206131;
	b=FrJtPHhVXtN8r7r+eqglPVrBe/pnlX8CQ67SziAY4PGdG98Yxu7rD9Bk4w17qf7n6pPk
	 dIKCtwoYHc23eGTpZYQIMDg6sR6fSiqgjosHJP1f631W6oKaOkOyj7JSQwx/Qlv5VC4Pr
	 f3BaeCJ4Drf2pH+/LdfEIJ6OVY2Yuo9l7ymT4BvNeqm5ZhHd1f71pKrHjMpmfXYzlx96G
	 ZVfYezPI8ZasCIBxVEsFiozoYqhrFwKup+2kvAeEb0Ga22rh7WR+HV/dwt7eYEiD2x4Zs
	 jmT+34dKwlVN6EyGrDxkJxa9sDz0XxFGxtWaeqSWKb7jTkdlx1rqCE18cpvbrwxa85g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206131;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=2VFdweTKW/wfRsuxuLfGcqhbIDaCVNr+VXl3bYUYHfQ=;
	b=cZ1lLY5OWMEEZsDX4CQpvuSPU6mot7dA1UA/9nrO8qLuWxWhe1r9jBguNBnppEducqye
	 8X8lyKAGQtecjn9PsicVnWKPxG510HB0WNmpt7TmGGtYmpGiqwz/4XwniSjxbDxBTe009
	 bx3dixww+nYrtwGUJvVYiBs0ka8FfQGxT8enfkICtqEA0uUEm6jxDRGEFS/DK/SfLT9NI
	 1T8wM7kugcc9leCTqDilY/X9L0y/Qf9UzdtOS/wCtGdf0xpY+Bbulxuyb/pgTwnuYJBnX
	 2VIolWrHFKiFxDAS6TwdVEvBegonbQnTvsFutnLqeigkQx3/3xNO0hAsK9reAqdypbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="azSLxqU/";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA9E606A68B
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFA9E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=azSLxqU/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=2VFd
	weTKW/wfRsuxuLfGcqhbIDaCVNr+VXl3bYUYHfQ=; b=azSLxqU/6EHQMaKnVUyU
	bhNkJRhykqhAzD1uj8a7MccQlagc3R8wytSvJIPtuJM3c7k6OH/1RMx+FCZTocPZ
	RbtRRea4NlG+V7CswzzaQIz2qGKmrTm4sIP5/kKUc9PjUMOwfP+Z9jxktivxJBIj
	dAY+9cpb+pIQxqVHxN9/6NJu5PwAEds3J/aP1tiy2wYLx8mdAn06XiqVxm/7COOX
	8k/kI6FQtvVmDT8wmCSfsaZqhXZQZg4kGV6GWVsRj2c1z6qcySRfwXwn3CXkrG8T
	l8JSUuPqRSDhLWqeskBOU3qBwvSjSdYDbO/ZKLmmiegPsXntVS9UAXFgU566aiGZ
	7g==
Received: (qmail 697365 invoked from network); 2 Dec 2026 11:08:46 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 11:08:46 +0100
X-UD-Smtp-Session: l3s3148p1@jsga1KNh7NMujnvT
Date: Wed, 2 Dec 2026 11:08:46 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Geert Uytterhoeven <geert@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	Paul Elder <paul.elder+renesas@ideasonboard.com>,
	=?utf-8?Q?Cl=C3=A9ment?= Le Goffic <clegoffic@baylibre.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v7 04/14] clk: renesas: r8a78000: Add clk_hw to clk_map
Message-ID: <aw_uLmb9pTZXpEY8@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <2662280c1da8bef86018c4ea2663ddf5b14f1639.1796043912.git.geert+renesas@glider.be>
 <aw_nCRWgQnS4_RDX@ninjato>
 <1a408154-72f5-4b1c-b0b9-fbe1ae618e1f@app.fastmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1a408154-72f5-4b1c-b0b9-fbe1ae618e1f@app.fastmail.com>


> Do we really need r8a78000_cpg_-prefixex (yes, including _cpg to be
> consisten) for each and every local symbol?

I would probably do it. But it is your driver, so you decide where the
boundary is. Just wanted to mention it.

