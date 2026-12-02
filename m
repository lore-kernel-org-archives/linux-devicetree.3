Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206325;
	b=1l2HdNIbwB7Co40d4NKJ1J/oOugoVodNJN4QvI95k6gO1mT4vJ2MSeVje0Hfn+SmNA/0
	 zT8pvUpNprMzyPoGsXTDHbZBbKU9mdJHOax2kHT5KMzD4HyO2Skt/EEtHzK8E3d7PbIkY
	 aB8VMqLrU65zrFDm5xWR1WYFJas1udKqUTygCGmFzhbD6Trao/wa0u6BmXTMLjUrAvkdf
	 tWGeSjChVX1cje/UYZrADUnwYOmTLsIw14QONABG86PMEEwD4DeiUyx+7s+L2wLBaoBAK
	 p45sjeexoiQrZw86cVIi9paZnWOmEd3lu9IheWy8bul3vu7yBymHHNrrj0BbjgFIRkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206325;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=MzeGJkdJlwBLzzJHx0S66rVGOeBJjmOjqB3gu0YzBeo=;
	b=4D5wQUPSb7qpm+/BF0CirglnutP9uHNKhZCv+bMKqjG0+2ZmczwPF2fJzJkgIXQlEW75
	 f6QdDj+VSoMuON6dcvC/v8BG4rkmbPiN2lq7d6kI+EVNExB+WephL/WRN/tJ774Dbf6sJ
	 jHSt4LVz0/4PXOoaFtUnpJIgbbG4F472D9UrCm0ifFKXlHiGGLvbCFjg7SxkCs0jAzQ6k
	 UrpfNdbtssA7d035NgdmBHZnJPnHVBJjRenlE+1wPamkT0T7tEiwMSPjAb7bC5NFQS7hn
	 auFLm8YZfd2s2laCcK9/YxSk+d05zMIUinF5Gd/+PPBs3twlxgOZppAix/VOizDnfsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LbAEQF4z;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CF7606A32F
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95CF7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LbAEQF4z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=MzeG
	JkdJlwBLzzJHx0S66rVGOeBJjmOjqB3gu0YzBeo=; b=LbAEQF4zO0kqUJprn/Cq
	g6HpMQUJIiFOsQES5WKCDPo6uh3nNHrcgpBe2hbNEePYht4L/nyjYNWGLnc4bDuJ
	Memk8fjSC+VDXRMpf16PXf5K/E8Tl5avXUfIYOCjti7eIqLKNGTQy0mtSkzKadMl
	4miU4pKx8RGE/BhDAe5KkaouW3J8xS/1EezTTdvpGHESp5Jvp1cV18cuJIf5ukhY
	63Ikm6yT7SRGp49tfpnX/oOVuZnbrF1TR6/IlW1CAKOJxnN1mAxPRKEPM7AJURXE
	k0I0egkSzzW/uUrfNy+6ZSfKmXBls5huCDduTU9P+If3lMj3SBQ47o6AKAlM39Nb
	eg==
Received: (qmail 698775 invoked from network); 2 Dec 2026 11:12:01 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 11:12:01 +0100
X-UD-Smtp-Session: l3s3148p1@+zO936NhYIIujnvT
Date: Wed, 2 Dec 2026 11:12:01 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Geert Uytterhoeven <geert@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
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
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [PATCH v7 09/14] pmdomain: Make genpd_get_from_provider() public
Message-ID: <aw_u8WmoYpQzlk9A@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <f331a6a00ba13d198bc173f2cf1e67d8b18d747a.1796043912.git.geert+renesas@glider.be>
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
In-Reply-To: <f331a6a00ba13d198bc173f2cf1e67d8b18d747a.1796043912.git.geert+renesas@glider.be>

On Mon, Nov 30, 2026 at 02:12:40PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Unlike the corresponding function in the clock subsystem[1],
> genpd_get_from_provider() is private, and thus cannot be used by PM
> Domain drivers.
> 
> Make it public, so the R-Car X5H Module Controller driver can call it.
> Add an "of_"-prefix for consistency with public genpd function naming.
> 
> [1] of_clk_get_from_provider().
> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

