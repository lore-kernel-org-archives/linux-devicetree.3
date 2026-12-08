Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746502;
	b=COJP/eLvX8sJwjsXadq0d5gwcjgnDz8JiSWsm0E9zsYDMSLzbTDAx01MWmvN5syAE3xB
	 kOqzHfZ8mmm+CXo4l0iRoSQBNQuufVq6k0LOvj61mo+8dgozXjG1Iqe8Rf80dcyj9qvzt
	 OUn10tmp54crCk13cPr6q4s+IQPt/+BJPyn9a7OVEI4hPJ498jD9bCJViqIYBUlMUgWl2
	 HKHW7HpMKhtbYIc4J06fAT75+YRfW3BFjRoLKVK4rYvocIe0Sjo5btVQv7GetzKQqaIrO
	 ZUjK+Wr/uaquU9Hy3VJBdFrnUfRnwT5EuvdIg9UujFwgr7HITSpMeG0/OyAu59iCRhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746502;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eXrBvU5tkPzh2dk0tFCtPhuGfO8t/RwcL6LjHa/+ees=;
	b=Z80FcrVkbDX+1vFm3qv6i45VxqKIA9SZFv5rOFlYzr71ir5WroYmWRRudpq6UIXbcOLE
	 QjL29+LX3MA3SPNAfzy2trx2938f0UFrYW+ddUA/U5z3brVxOT3gm8+T4c10rk6IdkMMM
	 Wavqi5NRtNfTrNgNi55+OyAIzRFfH/9BYgZ4CunJwchyKT7MjFhoRJaMM3uTmad61Q5ZI
	 e7/dLUAiSnJxU38mNjbiipRjRPGvSNgOxC2+cI2gRTKCrytqfU39IFufljKZnFQVVLkKn
	 QLnD6sYgHruHmU7ydk2TG7cr5aYmlWMXscA1s5umIVTvJ+Otkvz3JVKZ1Yeui7g2RyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1L0bqpS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79BB606A31D;
	Tue,  8 Dec 2026 16:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1L0bqpS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 595CC1F0092B;
	Tue,  8 Dec 2026 16:15:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746502;
	bh=eXrBvU5tkPzh2dk0tFCtPhuGfO8t/RwcL6LjHa/+ees=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K1L0bqpSgorcfGA/xdV3aEPPCgCaZPWM3dCF26pKhvupxGIlmK9cyrHSiUtNRlv5P
	 9/n988r5yiTPzzEeEziRvjlljkBYmuVJJcSHBN8duWynCv2P3bZpLnA3bJWpTcGX2G
	 f7LAPhOLurmQ+M1h+WI+SuOrxLfughg9syCS7WyCydo30m19wKvmaSM/NVp+Vydppv
	 szaxajV51aECWQp4Mxl7TfGGfrDFkw14HRFH9iX7jfyqLlGNQs7hKVPQie3a9uk1RP
	 aX74msUsxITFqs4wzk/qKfGybR09PmIj14FJOXQgfAQnMa+7Av6d+snrQdHICGHEf2
	 yVxQKeec8pdrQ==
Date: Tue, 8 Dec 2026 10:14:59 -0600
From: Rob Herring <robh@kernel.org>
To: Petr Vorel <pvorel@suse.cz>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	Luca Weiss <luca.weiss@fairphone.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Sreeshankar K <sreeshankar0910@gmail.com>
Subject: Re: [PATCH v2 1/1] dt-bindings: clock: qcom: Mention also SM7225
Message-ID: <20261208161459.GA447111-robh@kernel.org>
References: <20261201141508.70243-1-pvorel@suse.cz>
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
In-Reply-To: <20261201141508.70243-1-pvorel@suse.cz>

On Tue, Dec 01, 2026 at 03:15:08PM +0100, Petr Vorel wrote:
> SM6350 GCC clock bindings are used also for SM7225. Document that.
> 
> Follow-up: 134283324d404 ("arm64: dts: qcom: Add SM7225 device tree")

Not a standard tag.

> Signed-off-by: Petr Vorel <pvorel@suse.cz>
