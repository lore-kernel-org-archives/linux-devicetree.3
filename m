Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798883901;
	b=uvEmyaaRpgsAEMm28VSNZj4F96tMXiM9oV7i3gt2f8a1G/BRK2c6u3jcV0VrDNTymE6a
	 cCQGMxumF6IIAH3Xn/o2zEI4JBJqauzCXd5LVdQE/mFEjVnbwaULOyCngDOEVELoDzhur
	 gQNO3LAiWBeWCleb5k4OLi5KMY51soNHogSFMkSU83w9Bu1012XfQQXqdK3CGgB/5Vqjx
	 Z/hsyv6OpvtgIqLlCPBSs1aY1QfcK5SQEPEtQWb78CSs5hwiW6YMFIR06Kq8zC+6z1x3n
	 SSh3p/MDVSfOOnmGyHgajJmVUx4PKxcyln9PF+YK/jbWKsDHTCiF7FzfpX6xeO+Q0kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883901;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ODnjQMv1B/c7rx1FMq9aS+qRmdw31R14hDz4AUdrI7A=;
	b=lRqpS3WCISZjrICOnE8T6kFroGlvEcnWCUtPwd/YJIY2TWYji4z4ayJRafx5VjkCXTYH
	 Sxuxzx2tU4rCmgbkyg345qJwmbQa+oP5mPDZsnhI2vH0I0HR6cgPPX74mLT81uSluPIOj
	 QW9FkhUMV/MfU4Qdx5tegHzPvLbMOv5nMczn0/XO0cDLYH2kL5yIR6Xt5ZJWzu1aSz7kQ
	 0QzLVhin4S0fjdEGmG20Mkjy3MwMDvMkBI/Xve1Ocq1SXCB2VlVprwwPFcQ80mjn8DdCK
	 FJ6lFWzW6xwGxp56sHUJsq6IAWjs9SkQSMMvCB/k8E+Jpg7/xNCOz7cEK4FIKJof3PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGWGfXDV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9243F606A31F
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 09:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGWGfXDV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EED431F000CA;
	Sat,  2 Jan 2027 09:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798883901;
	bh=ODnjQMv1B/c7rx1FMq9aS+qRmdw31R14hDz4AUdrI7A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iGWGfXDVxDowI9ufe8V00ZUYDq+nM5As6bAuACUfGbM8ndO/hrOmHDQdXhH//cRTk
	 3mjUReWVBWPe0qyr+Penmmr7WfCTwDOcWeHbLTQOoNvZFG7fe1mltqXd2D0GnJFQb3
	 3BiTQAP0vRvv1e7zynPOItE9VM+Vm69p7pkv8w2QnHL5OYWtblHeVvv5P7Zf2aetZs
	 K01gOjoM9LGEbtvSzi0sS5jZhi7grgoxU7PGteU6PxcLUFp7dHu2yZLL1egLCTpWfx
	 AlzJTgcaTkIvOg6TgLoGWr2nyOnxeh7H54ZTkMvCIV2Pf92g433BurXxvmgth9t5Sm
	 OfNKiiniBYqGA==
Date: Sat, 2 Jan 2027 10:58:16 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
Subject: Re: [PATCH 02/10] dt-bindings: vendor-prefixes: Add Gigaset
Message-ID: <20270102-optimistic-perch-of-debate-14eef5@quoll>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
 <20261231-mt6763-initial-v1-2-5511d03af302@erikinkinen.fi>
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
Content-Disposition: inline
In-Reply-To: <20261231-mt6763-initial-v1-2-5511d03af302@erikinkinen.fi>

On Fri, Jan 01, 2027 at 01:45:54AM +0200, Erik Inkinen wrote:
> Register the prefix for Gigaset smartphones, including the GS290 and
> GX290.
> 
> Link: https://www.gigaset.com/pro/hq_en/imprint/

https://www.gigaset.com

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

