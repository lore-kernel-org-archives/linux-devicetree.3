Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089114;
	b=BZScWPzFCtCzMYTlxXpxQlAxnKlw7opG0E6n+8+wHFOQWe4WE3So4BwncX98Dsys1syR
	 L/xNRlSCn+eMoz+71XoiZvzsMp2qeHmWYRYsTSJGfZafv01pTm6fVMI4WKzhXk0QSpuWB
	 mivcLZ6fJUAePwB950A/wjA24cLULpEhNQ0Ji/llZjMXVs4CigxSZVPel+RDS7NkF5aE3
	 2puES91yer5S5GAFBzSQK6KaUZB/GaqFD0OBl9QSdvUqfvte+5nCkzzqoX7KFWTUlg0n9
	 4CRbyUOzed/413ysEKZTovwvhvLeE8HJdZIKGYioOSQn4WbSGsx6vwOV37HPuRPg2cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089114;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:In-Reply-To:Subject:From:To:X-Mailer:
	 References;
	bh=vvFW406faKbvSHvVZSlvvBrGvJDECyYw20K/CbIWYDM=;
	b=N50cAysl2XX6RZSvpWrHbXyAgGfvXRzVxm8xHoVXR0li4Pq7xPyh0tAaVYZlom16+wgk
	 V5uE/TzX7G4MbOlOn/CIyXlyPwpD+Ol7KptuyoRO4+lDR10y8cQA1Mo72Qr+Feq50iRaA
	 bTKB0SCBwRGuXe/zK7b0VlFEiTc+Ay0+4Fy9t/oLWzKlquo2Vxreu/S5H7myU39wrV7+Z
	 fBXt7C2s86IWXERThDtvk+q8/HxiZmkO0Ba2lfYPIV+DAiMlKEgDL5ki/6ihTry16BZsJ
	 M0N4XDYO9CU09p+FqmX3SFERm4+UWgDpucHJRPkE7LMX3be0C2CW1CwQ21TOE8TqesQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maxwelld.cc;
	spf=pass smtp.mailfrom=maxwelld.cc;
	dkim=pass header.d=maxwelld.cc header.i=@maxwelld.cc header.a=rsa-sha256 header.s=purelymail2 header.b=mU9MekbM;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=XbrMlhnb;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA30606A32C
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 15:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EA30606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maxwelld.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maxwelld.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maxwelld.cc header.i=@maxwelld.cc header.a=rsa-sha256 header.s=purelymail2 header.b=mU9MekbM;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=XbrMlhnb
DKIM-Signature: a=rsa-sha256; b=mU9MekbMSB9aC786i7cRmFUKpA0FEedCpK82O4WqRj/2yjbw9HbbnvH+B8pl9oi53D5dcYLUs0E9HOZPDgGeKSGT+8wAsmS7tSAyrqPg6pL6ug/qHPZg2IBD74JJVceAi0E96j6hZNDntyFMdvlEfrCZKxW7A6+WZhN68ywrmfKeVCBt8/5o7GVcOK3HJYPsUlA9yiOuutclzcBg+oP5rcHIT6y9BNLqpr8hWQc6rTkK/BacfiKlxuaz3h7uQRsjDPVTeX91Oibi3IsgJ9dflWwSt0XXTozAUwpPcNlJPuiA6TMJVoyKnPRgASsG+iqxSMw5Qv9yGZw0Ewxc43xhWg==; s=purelymail2; d=maxwelld.cc; v=1; bh=LwpC4/cVL9yirX6+sRAdQq+uE5ApJx2JsiyYgUthbNA=; h=Received:Date:Message-Id:Subject:From:To;
DKIM-Signature: a=rsa-sha256; b=XbrMlhnbiUqER1+O0HoOX+20IOX9MfWGah6503Fb3+N2+KZB3mlnZBXrDvNkrDgQNki0171BIgE7hURqqD+Ox8rz728YXS/nFFMf6DorJf1LjSffwvJBuIUsp/WHdGMXwuGbeHuUB8gd87+dBPuyvkRRxN/fu2cZnrXKpeQxMcJQd1ZaIGGgHT6ama0BWSSOKZsSoq+lg2Ri/zWN1i1RdWwJBFabSxs1YjK1Q+6tevFyhzMkaHW9e3uOfHBcl1xDdMP293iYU0YTBaY0a2mHV4fmiTNyfYqlB+Tz+SDRyIhCL0WbC/kFldi3sZCLMq+X7kzTjlng37ZdWjI/XBCOnw==; s=purelymail2; d=purelymail.com; v=1; bh=LwpC4/cVL9yirX6+sRAdQq+uE5ApJx2JsiyYgUthbNA=; h=Feedback-ID:Received:Date:Message-Id:Subject:From:To;
Feedback-ID: 1013395:40550:null:purelymail
X-Pm-Original-To: devicetree@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 229713089;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sat, 12 Dec 2026 15:24:31 +0000 (UTC)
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
Date: Sat, 12 Dec 2026 09:24:31 -0600
Message-Id: <DNIUWQ5D9E9Z.INV7L9EMD7H0@maxwelld.cc>
Cc: "Joshua Crofts" <crofts@kernel.org>, <3514767322@qq.com>, "Jonathan
 Cameron" <jic23@kernel.org>, <linux-iio@vger.kernel.org>,
 <devicetree@vger.kernel.org>
In-Reply-To: <fd688328-339c-4ab5-b857-d4cbc5988671@roeck-us.net>
Subject: Re: [PATCH 2/2] iio: adc: add NXP PCF8591 driver
From: "Maxwell Doose" <maxwell@maxwelld.cc>
To: "Guenter Roeck" <linux@roeck-us.net>, "Aurelien Jarno"
 <aurelien@aurel32.net>, "Maxwell Doose" <maxwell@maxwelld.cc>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261211-iio-pcf8591-v1-v1-0-916dc73e6190@qq.com>
 <20261211-iio-pcf8591-v1-v1-2-916dc73e6190@qq.com>
 <bf3a5f90-cf3a-4808-a649-a0739b49356d@kernel.org>
 <DNHX28NG7AG9.221N6RRJAH8X6@maxwelld.cc> <axw6CzCO2yZ2tQWD@aurel32.net>
 <fd688328-339c-4ab5-b857-d4cbc5988671@roeck-us.net>

On Fri Dec 11, 2026 at 12:28 PM CST
Guenter Roeck <linux@roeck-us.net> wrote:

> On 12/11/26 09:59, Aurelien Jarno wrote:
> ...
>>>>> +static int pcf8591_read_raw(struct iio_dev *indio_dev,
>>>>> +			    const struct iio_chan_spec *chan, int *val,
>>>>> +			    int *val2, long mask)
>>>>> +{
>>>>> +	struct pcf8591_state *st =3D iio_priv(indio_dev);
>>>>> +	int ret;
>>>>> +
>>>>> +	switch (mask) {
>>>>> +	case IIO_CHAN_INFO_RAW:
>>>>
>>>> Wrap the case with brackets, as guard() needs a scope for it to work.
>>>>
>
> Maybe use scoped_guard() instead ?
>
> Guenter

guard()() with {} is what we would usually use in IIO; scoped_guard()
isn't used as much for some reasons I can't quite remember.

Max
