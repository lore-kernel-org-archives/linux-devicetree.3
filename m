Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577788;
	b=tebk8KksJXqBVifnHDh0XbiBp4Q/xipjffltYu5tUZfkQ/WCMsqJO1ykB+/aobXdXegh
	 tvjdXgIbtjh7TyzF4kgK54U1SXo0jAd2lgzA94eUkdA8CK7lGmp/EB9JsUgWweo3oH8bQ
	 Ys1labhdKVWch4w2ABzUB7Ji2GSVl41KuGZoZUMIMoBnMvmigEB+Hc77gx14gYq2QHsLi
	 CJhwo2Izq/msi/9S1/DBqZ/f6iaRsqD1zPH9DASCWT1259467J7BAU3chS7lRSA8Mr3XA
	 5KccbhVJJVzIO7zAvV4FGFrDLjMEz1a8nxxcsKHOKP/qWttGo1RJi6xgWBEmwMBOxEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=8aT3XScN3vh0eRICq+kOv8ybqqrk85QbWEHh+gwlDeQ=;
	b=DGh5gLoMSWlgQPnhLbW/ERKI3H1GO9n8MpZ1ohg4ZCqoxRUSM6M7cNmue6NvLrdk8Ksd
	 cyWkTQaMzfwwSMnpJiCPTsfVrWkiGWrpJmoL9LmnLAk6mmjx08At6C0Lb2Pyufpmo9DPW
	 oEuNXtUt1Rg8VLxb7v7azifnxk2B4dtbwlYTPwbBoitIiGq9wZfHczVRxfg49e6PAUQw2
	 ZbbKQ56IuF2c8tUEPjofsBcU80lMIsKqfVSVRzfhIF9GVioBQ5scmtrEK2VbhIGSuV+gq
	 jOo52hrALRIE05TYqntC2yE7vDdcWmpGXYiyORouD9XBfBBtKF4ElGz1VmdVXapkCLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Aul22tGS;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE85606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFE85606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Aul22tGS
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso10327775e9.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 23:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797577786; x=1798182586; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8aT3XScN3vh0eRICq+kOv8ybqqrk85QbWEHh+gwlDeQ=;
        b=Aul22tGSlay0vq/hWpM9AeLQIYDqCo7zOfXJXooDs7r09zMKQmPBKn8U5YeFvkp2Hr
         JIuN94HMMQx9nJYUNlKiQ1QjlumOZFr5+Wx0D+lFJ1YGy/d22oMGSHvGcQnp4YcensT2
         r65pnzabH//UnitKCr8K3iqGdwr+oExxSqHmK4Hd1Whjbh+L/F+uEm5gYt+EUcewQJxf
         GWAjC+5jcwHeXNz9cGzbvaTeU90ZsBBHnv+4fL2pBUxl4iyCvrTX1gg7qY6rfOW3nkuc
         VxJ4LLVp6WUFENTEfo1Y3IkP1TXqWaAs37EW5BcOcrbDERXoaDcKDaSqlYwrH2hPgBpC
         3wvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577786; x=1798182586;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8aT3XScN3vh0eRICq+kOv8ybqqrk85QbWEHh+gwlDeQ=;
        b=QccfqyRJXhpxXjkrXimJBHuzu6MbDUiyHNPQIUmBTJDlYF79lP6RDS3hj8mjwU7GZI
         R1/h3a/K9IsibcJ8Pa4vmtInmDKuYNvd7avNzXhgCciXVU9JC6E1dnb+mAmjasPQxZpy
         Mn8tZzb8jLniFJNgBGE9T1nS9T8NLBP60h2GtI1xRs3SoPH6hKlU1PX35Rx/hG4c1cJa
         lDYI162U5MzrUyJJ92074yK1V7KO/jiC0NO5+DkDq/M+aNSfxL9Rk+t3pHnxhWlWjP4/
         Gxnp9ArEYwN0fUztGkUhNZ9VFUpZ3ow2vuBzKoJBOPIRz8T/R+mbexcl/DQhpHvjZh4M
         mf7Q==
X-Forwarded-Encrypted: i=1; AL+hErH9r/mS3PoUGOVVe3qlFTZsFOQ0mgiAK2siDD5FDIbsliZSY9ndTZpizSdCKu7g2HGue0D4WhROJEyV@vger.kernel.org
X-Gm-Message-State: AB4q+uG/e3mLUzJwsOHsnJf1w9Zi62LRj/BB97ys4Vux5SfQJdlJKQPU
	1HxQeIlIfgOz1QpNmsWRGg9M4pMfe7BbApfLLye6fhmf2UP7ZI9M5+EzJqOZPlk99kM=
X-Gm-Gg: AZFdTZfKzTlAHPbzspxyRvRswptVzy3vrpeJH0DT9mWvj8voyoAUO3bODZZdvAKcVri
	+Xkf8VTBt1xyyfBRHh94V1ZOMDbUW/LRPe3HZZVset6esyUSKwtT8VOMFRM4Sd8LtxMs4AtOv7q
	dzM8h1I/K7PJ3QTBdCYjHnjThfyQd7QG0J3ps4ownJI7wQo0G0lKxHJ7k+M0FuIJICKdj2bJt6H
	7f2Hf+pCrRezoV6PCHmBasHMMvyrrhvi9uFmKBogXVu2jSaps8fgrJOW7VbBHkxQriOZorhTBgh
	/4NlhmY3IRGcn0PFFoCQXc8OCptdY6xmmTF8oWd5AE7VfUfoK11XcZ736uZx/UhvdYTmrF8uIBD
	5boK5WcOv49fpUeozCNwAXFw9JxtAxBRVc8LXXL5FW5x3lnQWt0oLmOQC1uUeE6QNXCyFeJD6Mn
	1GSYzwKGza48K78NbvM+JhNz6blx2SO4UoKGQGd2gTM5o33tNMu9Qh6e3PuKDrECPvUQIQmh6g4
	AcW09cgkJiozGuwz4EljkBlwD2g7KhxYMA7r7b9NGiqGX53hAYMSdl0C0Sh3ZZ+iNPKDtVWej7f
	zyED65y5VYKhBkarGVcJXeZtrXX+w91LPKAFNCuSp6r1bnTqjwiZLps2Qn3gEq2Z3/sQ4I1LEaX
	GBA==
X-Received: by 2002:a05:600c:4e86:b0:4bd:8168:edb5 with SMTP id 5b1f17b1804b1-4bd9e069893mr81677085e9.2.1797577786180;
        Thu, 17 Dec 2026 23:09:46 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4adeeeasm19741895e9.3.2026.12.17.23.09.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:09:45 -0800 (PST)
Message-ID: <70a8676cbfdb8a4a270340b518f1d20c7865128b.camel@linaro.org>
Subject: Re: [PATCH v2 09/18] iio: adc: s2mpg10-meter: add sampling
 frequency control
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, lee@kernel.org
Date: Fri, 18 Dec 2026 07:10:25 +0000
In-Reply-To: <sashiko-outbox-276335@kernel.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
	 <20261217-s2mpg1x-odpm-v2-9-662d53412758@linaro.org>
	 <sashiko-outbox-276335@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

On Thu, 2026-12-17 at 22:42 +0000, sashiko-bot@kernel.org wrote:
>=20
> [Severity: Low]
> Can these two separate READ_ONCE() loads of st->int_rate and st->ext_rate
> produce a torn read of the effective external power sampling frequency?

This is a valid concern, but the torn snapshot only occurs on concurrent
writes to both rate domains during a read, if preempted across two separate
concurrent sysfs writes.

Anyway, I'll fix it if a v3 is necessary.

A.
