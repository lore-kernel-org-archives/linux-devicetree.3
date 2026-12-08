Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696465;
	b=b/JcDXvAAxldnYsY7J1YqOZ2EokTDAhIcStc7zkZCZIJUTCmzYWZL40y3/WDtl9x/V7I
	 PdAb7EBhWExvB0ATV6W29bppXEXbKciBDrYohgxQceXPapY3RILiqOxD1m4G6KGMmt58U
	 UnVaJrczvkTyw9XrfzEdVl/AWTaZO3vGeTUT7ITpQIWkvxotYdR7Am24qqpZnzzLc1GUz
	 D552FBFtBqJNZpCMsko4xu1iJ9gO2VNknqSeWsp9mq6btzK5u/L5j2D34A5Nuz7FUi476
	 N2e2iMLB5JXNgGL7xLeGlvZuPGzr3aCZuOXYlRCtIoGn9VahbLwcStMFEFleYqJKSRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696465;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=ASPq3QRdDu+EeTNxOTTWuTf+uQIUZizufjkXNyi5MH4=;
	b=X2gcFaaEfAlsG487JKjm0ZkAinG61lO473Fm7Rvt1L6zj9M53gERq7PpXTueC/ZiTwSr
	 w/7Fkea66bz18d1UbDKfNRbkZZwZ7zbpfsPqKXSUxU+F0l9+V2gDQ95zjPEIEabfuCjQg
	 7yuBYPnSUZt2X1eKk+5f0PbHJaMMsNbwq2tqOfNWmhXt7DHnUGJ2QZud7+qrC4JyIpX/J
	 a7G6ayLeuYVeRMT55CubN5m2qANbNals9DAAjd705a1O0mL3RHTrHNzisVIxgMcSTHNVq
	 DY6O4KUH4faJc/coDK/oA6/eF7/M9Him5vfTgVHcTPjF6XYyVYOyaUpWLel6dIIkeyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=ir3dtQpF;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=KlklcPmf;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 348B4606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 02:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 348B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=ir3dtQpF;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=KlklcPmf
DKIM-Signature: a=rsa-sha256; b=ir3dtQpFDOyO+xdXXuh1A4yGJqad9IK6ioPnpMBKNWGN2RNsHZNkZAJ8HCdPMrVUt479QYxYDysHPqGoHYILvsZOU8NZ7WpijTXRmsI7/HuW79PHzjmhk2KXyy5bGZd4b+ln4ydYIzT5HLK4mtGaNXXEmTi/SOT5XsJBrxVtD83U6MVkSc2PAN1SUoE7omVCV5hiTfgsS9Wbfux/EA+SgGJifNor0H4/Xv+UVabJBLXqnB2y2rNcA0QXX1dUoF61WOYDqk51CA9fM0h7Q7WT7BAa8ZHo2ZIQeo4ye8K0l20SS4NmbGuHsG8VsnkTHcA3tKai6aZ8p+hcPxOfLy2XyA==; s=purelymail1; d=jakkapong.dev; v=1; bh=ASPq3QRdDu+EeTNxOTTWuTf+uQIUZizufjkXNyi5MH4=; h=Received:Date:Message-Id:Subject:From:To;
DKIM-Signature: a=rsa-sha256; b=KlklcPmfNcmyUef0x0mU7TVZG35Nf59pNbJkGz8p3A6M/pWEqQ7ZiH/OvaBIGibNFGp+kJyRg6rbVGfRjJE9e0gBVLdI1cMNvEkvrqCEI+vPpML9kAfr8mhzL+H9NPsX2aBrw7PzCDJBO85CVjtP/iTlQmvHuNqM+7qu+enqiCyiOG7YpwHCYssdpi2mx5h80/dPUiU1a1dLwfL229iwLCENK+NF9/2gQxBaa/JXpncSwynJy3waqJmXRPfufuiov/WLQair+UnvSDittPb/nG/5mdwvLUpvKywP/ewrfDtgZm83IE/aGyz0fhR6TpeYao+VDZQR9OycTiFi43b+yg==; s=purelymail1; d=purelymail.com; v=1; bh=ASPq3QRdDu+EeTNxOTTWuTf+uQIUZizufjkXNyi5MH4=; h=Feedback-ID:Received:Date:Message-Id:Subject:From:To;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: devicetree@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 796573644;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 08 Dec 2026 02:20:37 +0000 (UTC)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 09:20:32 +0700
Message-Id: <DNEZQAB6JQ9S.2DNPH3ZRS9ORR@jakkapong.dev>
Cc: <linux-iio@vger.kernel.org>, <jic23@kernel.org>, <andy@kernel.org>,
 <dlechner@baylibre.com>, <nuno.sa@analog.com>, <robh@kernel.org>,
 <krzk+dt@kernel.org>, <conor+dt@kernel.org>, <devicetree@vger.kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: iio: adc: microchip,mcp3201: add
 MCP3302 and MCP3304
From: "Jakkapong Saksrisuwan" <me@jakkapong.dev>
To: "Conor Dooley" <conor@kernel.org>, "Jakkapong Saksrisuwan"
 <me@jakkapong.dev>
X-Mailer: aerc 0.22.0
References: <20261204110214.40106-1-me@jakkapong.dev>
 <20261204-freeload-dish-f924feabc1d1@spud>
In-Reply-To: <20261204-freeload-dish-f924feabc1d1@spud>

On Fri Dec 4, 2026 at 11:56 PM +07, Conor Dooley wrote:
> On Fri, Dec 04, 2026 at 06:02:13PM +0700, Jakkapong Saksrisuwan wrote:
>> The MCP3302 and MCP3304 are 13-bit output (12 data bits plus sign)
>> pseudo-differential ADCs sharing the channel configuration of the
>> MCP3204 and MCP3208. Add their compatibles to the family binding.
>
> Please provide an explanation for why fallback compatibles cannot be
> used.
>
No compatible fallback, MCP3204/08 take the same command but missing
sign bit on return where MCP3302/04 need two's compliment.

MCP3301 is missing Din config, it would not be able to interrogate
multi-channels need of MCP3302/04.

Best regards,
Jakkapong Saksrisuwan
