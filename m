Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695829;
	b=tpognUev+9fqhGHET1/kP3yfLV4o9xSBx00QPrwzwB0ZTJXr5nUXtC1n/S3aoJAIy9PJ
	 UIbHBbWDF35KNv47A+JYFVB2rgocPTsIEGF6uJrvn27GbKbSBlwanmsgw24XU9odlQx5h
	 Ctt2KC3nP4e9qLP7JnndBnZjCZbnaXkMzlsBxUd9ecNcOEJXosYuJtVqdbQvrTQPm3HBr
	 LDy3pIAQDelWQSAYMwYT0D3byoCffZsZ2Ns5NnaEN/zp03svW0Y486NKc3RoYxVTPnyGo
	 EMUpTG5mqRM5A+SYOXsAglMEeNexO9jh0usrQpKV2V5LIZUy6cxAizbX6IY7ihzrFag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695829;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=ceep2Rnef1NzgX1YLNSfJjE9ohC4lEVe+AisRDCbIjk=;
	b=Gg66e0X8j3jEi7u0myvEoQRnGlmZDToitU6byyUQqLGCHHyxa4t/wMwBCpsKMeRtAUrE
	 Q/5mCcwHIMFf/Ivy184uCc8paJLilNGxqUcMAzvzhwq8c6pbFuKsjV9zHptoa6ceVX22g
	 zGKEJxvxp96je5YbBOh2HZ7LJbo8nsyxP3QF6h6P40NJW1FnqJgvy6LzvRq+p+SJZYJfq
	 siAVg6mM5JQoBoBdJJeiO1oKtgeEDc5A/hBRBWIshbsNizci1gC2Undq97l8UlIF9rzRb
	 +rrxKyp0SNylhos9x7E6I+2psVTkXi6EfsqkljkgQnUMTJctJwmZQBXpxnSN6GQqADg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=Ms0SBUoD;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=IJQN3O8u;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196A9606A6A6
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 15:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 196A9606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=Ms0SBUoD;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=IJQN3O8u
DKIM-Signature: a=rsa-sha256; b=Ms0SBUoDzas/1+r/4NhUBuXFQ1iMGtgVZwAWwctFSy21xQ79qvsrcfgwdKQTTNHByq79q2gbp+BnIY+Qv8izxkIdUsYQ75hqPqzUYKPQt7Do5DRVdd/JNUMx1/tBUVx7ekNgn71/G86qntuj38d9ReEQw2BDTqc6jGMw/GYI46Rne1ZgC5qvz0g8QnzRNsvfCi7da2nG5v0AluSwD9Jpz51UHUJMPZaI4YCoJgsU3BgZISHa/gEbgzc9idWyQKlYFGhSzXntwS4cbvnsooz8+3Fr7WG39RKgnfS6+82pFAsykpZT6l9beVWVntp+RhpgNYY/zhoDSLMYS1wPPCmEYQ==; s=purelymail3; d=jakkapong.dev; v=1; bh=ceep2Rnef1NzgX1YLNSfJjE9ohC4lEVe+AisRDCbIjk=; h=Received:Date:Message-Id:Subject:From:To;
DKIM-Signature: a=rsa-sha256; b=IJQN3O8u5mEOJ8b4f0V/Tu68LY0C6LXbQiKCUxrWA1NEuFldIRNM8ioUl2BOe7D3JsbvSsbSPkdY7VFO3QevFrUTOrZXNDw41zLDdEXdqUccXga5LrDIcCiHzbqZnWwxgJ0M01uwMLBWeefKDCMe8mAOx/y4ObbWPm3AknxZ0eChHqjY62EBpzEuc46u7ocmDIMu7bhtaCS3KMHUM/DXBL5MnecjG2p3daV0rejWMoYXVi5jUDPP2IZKAJoC37hXRRKfap/d84JI3MCis9efEqeoREi/HphU2vY4GOz0j6ZjDkT4sLCRrzIChg/CUQnL3nkk+yLz1tVyX22WX/WKmw==; s=purelymail3; d=purelymail.com; v=1; bh=ceep2Rnef1NzgX1YLNSfJjE9ohC4lEVe+AisRDCbIjk=; h=Feedback-ID:Received:Date:Message-Id:Subject:From:To;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: devicetree@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1704572837;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sat, 19 Dec 2026 15:56:50 +0000 (UTC)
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
Date: Sat, 19 Dec 2026 22:56:45 +0700
Message-Id: <DNOTZ85NKTLK.2KW0XR72RK5XK@jakkapong.dev>
Cc: <linux-iio@vger.kernel.org>, <jic23@kernel.org>, <andy@kernel.org>,
 <dlechner@baylibre.com>, <nuno.sa@analog.com>, <robh@kernel.org>,
 <krzk+dt@kernel.org>, <conor+dt@kernel.org>, <devicetree@vger.kernel.org>
Subject: Re: [PATCH v2 1/3] dt-bindings: iio: adc: microchip,mcp3201: add
 MCP3302 and MCP3304
From: "Jakkapong Saksrisuwan" <me@jakkapong.dev>
To: "Krzysztof Kozlowski" <krzk@kernel.org>, "Jakkapong Saksrisuwan"
 <me@jakkapong.dev>
X-Mailer: aerc 0.22.0
References: <20261208040902.66513-1-me@jakkapong.dev>
 <20261208040902.66513-2-me@jakkapong.dev>
 <20261218-massive-inchworm-of-tact-f5dc1b@quoll>
 <DNOI4RB3O53K.28EI8JAQ96TMM@jakkapong.dev>
 <c2fcf4f2-173c-4ec7-8a3c-04f33c3e4af6@kernel.org>
In-Reply-To: <c2fcf4f2-173c-4ec7-8a3c-04f33c3e4af6@kernel.org>

On Sat Dec 19, 2026 at 9:24 PM +07, Krzysztof Kozlowski wrote:
> On 19/12/2026 07:39, Jakkapong Saksrisuwan wrote:
>> On Fri Dec 18, 2026 at 1:58 PM +07, Krzysztof Kozlowski wrote:
>>> On Tue, Dec 08, 2026 at 11:09:00AM +0700, Jakkapong Saksrisuwan wrote:
>>>> The MCP3302 and MCP3304 are 13-bit (12 data bits plus sign) differenti=
al
>>>> ADCs with 4 and 8 input channels.
>>>>
>>>> No fallback fits: the MCP3204 and MCP3208 return unsigned data, and th=
e
>>>> MCP3301 has a single channel and no command input. An MCP3302 fallback
>>>> for the MCP3304 would expose only four of its eight channels.
>>>
>>> So a subset thus exactly the meaning of fallback compatible, no?
>>=20
>> I'm not sure if I'm interpreting this correctly.
>> Are you suggesting that the driver that expose 4 of 8 is consider
>> fallback compatible?=20
>
> If driver when bound via other compatible works correctly with only 4
> channels, that is exactly the meaning of subset/superset of compatibility=
.
>
fallback added in V3 Patch

--=20
Best regards,
Jakkapong Saksrisuwan

