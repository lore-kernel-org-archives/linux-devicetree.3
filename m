Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396261;
	b=2FaKzCRxynTHR8fEfVgIY6hy3NuIEtrFNFbE5/TuoTZCsFaSGAdlZSGqZ8MgG9iEYzPP
	 ke19kvzCMsYKBYXACHazgp4jNkq3G+iwa6VZhDWQU7WG6aOBBUg0vfaS0pS+W3iLM4BZ8
	 tjRRwu+4qDD79c4uXSa9kFyriXKWJrc2w4ggi6oHhDSOgBN1nNv1P1GG7irJxUU8MVgLJ
	 Z934CjOulcYlYvfC9vAjL5L0NyXX2UTA3Qw67katejASgiiULXTIO6imxckKgfvx++882
	 VTqsiPkksJ25SFf/pv8xiKAWSk6bzFrEkqmDs7qAfr0gx9KL5bc4PcXrEtPVm/hB5kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396261;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:References:
	 In-Reply-To;
	bh=38lfFDSP/uPD4UwXOrwRDG5hmempSKUsIAnAJo5qS78=;
	b=nPOptwujqaDZYnTPUGpfygLcTxXKZ8Tssrnb07mIrvNRzVeXFAP+fO0ecI97VSapVNOM
	 /z5zXU2a3d6bUO8kqietqMUVXTbmrgzv7tvuUTdXhrYsVErJq7lNOKnb3Zt6C/Z2HG47+
	 Ff5X7VHCQSrraxtiHDDB2KZ/3P+3w+ILNynvWkVgX5BNm+0LekJJ4QMNJN4xOu9adUI0T
	 AAIUKK0AmPex2OvtLdZib7LJ/n5CIXMD1W0U/ZkwPOVqSMyzVMQMZoHevUb5lNVGwUz8S
	 httEstXHmwhycCVIEOtWtzGft/zV56wfs3NR87+wJ+bk8ztyBMT/uA+kJ6xW+aN/kRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=mks2hnR0;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=F2Ugef6b;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDCA2606A681
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDCA2606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=mks2hnR0;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=F2Ugef6b
DKIM-Signature: a=rsa-sha256; b=mks2hnR0OWk9HouTkYKM926bOJwT32rk/s35TcpHdcNqeY2ntiC+3xo8RhoOpOIIMJxVlDz5Tp9LcK6J2zVEcwZo7ngIy0j7pkYOd+m327JnUIsrI5A+ZF8RX9UAV9nCc5Et534STPk+WCOIk1JcGCGTxpmzgQiUgn8FyYDsT/AtiMiM/OgB4DCz/IXGaJ89u/mFL6BWhbO+M79v1GS2ztXu1nZdaHQcENO0XbtuyUlb4lqdcpsQHNh0IQGS1BjpRDQWWMVEx1HzgiO/83ycwFr6NjAa0Npe/Zj/9eT7Hk/pTsihY9nBvr6qknM/HqjOMIE/vXn0T+gEMFrBUasOwQ==; s=purelymail1; d=jakkapong.dev; v=1; bh=FPXoTIL1iXmX78szacp5Rx2SU91R2fQ2CfAdl0SV7Wk=; h=Received:Date:Message-Id:To:Subject:From;
DKIM-Signature: a=rsa-sha256; b=F2Ugef6bxSiv8P8IpTP2OyZS2yqiRL/PiccmGpqpCZkUAWuGneRKBOaurKkBhBPz4T6hnmbZ14F1PSaLUu7CiVALDDCvPNiKJPPlUgpVm4EOLCK+IbWtTxsLXmp8sAdtaIQqlLaQHICI3OV9Zim76hbaDmTKDEB/dDTC6Czir1EAbURTnoXIc3YprAlBNDFW4Ln8vKZUDZCwR2TGoJR7s6kjHEzxHDnGoVuY4CBN1DwDWZXkHvNEnmJG+XhGIMmHllptddRoxikHppuuXa1kfKkzzAGCgZu0sB78ckaiFji2GJQEbkhFq/8voKD5sd637Glmy1aRElpNKVpkre3A+A==; s=purelymail1; d=purelymail.com; v=1; bh=FPXoTIL1iXmX78szacp5Rx2SU91R2fQ2CfAdl0SV7Wk=; h=Feedback-ID:Received:Date:Message-Id:To:Subject:From;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: devicetree@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1470861764;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Fri, 04 Dec 2026 14:56:55 +0000 (UTC)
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
Date: Fri, 04 Dec 2026 21:56:50 +0700
Message-Id: <DNC1B6AP8N1C.OKPXJ5E72BWV@jakkapong.dev>
To: "Andy Shevchenko" <andriy.shevchenko@intel.com>, "Jakkapong Saksrisuwan"
 <me@jakkapong.dev>
Cc: <linux-iio@vger.kernel.org>, <jic23@kernel.org>, <andy@kernel.org>,
 <dlechner@baylibre.com>, <nuno.sa@analog.com>, <robh@kernel.org>,
 <krzk+dt@kernel.org>, <conor+dt@kernel.org>, <devicetree@vger.kernel.org>
Subject: Re: [PATCH 2/2] iio: adc: mcp320x: Add support for MCP3302 and
 MCP3304
From: "Jakkapong Saksrisuwan" <me@jakkapong.dev>
X-Mailer: aerc 0.22.0
References: <20261204110214.40106-1-me@jakkapong.dev>
 <20261204110214.40106-2-me@jakkapong.dev>
 <axKwUeYAWOxVldNc@ashevche-desk.local>
In-Reply-To: <axKwUeYAWOxVldNc@ashevche-desk.local>

On Fri Dec 4, 2026 at 7:21 PM +07, Andy Shevchenko wrote:
> Did I miss the cover letter?
> Always when there are 2+ patches in a series, provide a cover letter.

Adding in V2

>> +	  MCP3208, MCP3301, MCP3302, MCP3304, MCP3550, MCP3551 and MCP3553
>> +	  analog to digital converters.
>
> No. Study the mailing list archive for linux-iio@ to see how we recommend=
 to
> make this kind of list flexible and scalable.

Will change to one part per line in V2

Best regards,
Jakkapong
