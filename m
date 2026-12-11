Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993567;
	b=my/6CKQrhFKrh7DY3NauVNvA7/nadhWRqYbaE+gMUqBzBZ296jTn1pdAi20u8+wmDTLR
	 bF91xdeJnDpfyGLAAOyVIryHbK3Nr1pCY3ClnYOlDH6zk4S+q3dxNROgx6GdTmoYDu49Q
	 XAMNlG354lqjBtmwJ8q7PVuE0aSj8KjpmIF0xNOd3Nm9t8Wg3AMmOywIP2zjfrcWtNSrH
	 +fDj7p849dB3gwL3FysS/508Gmbkw+m53Jc1mbxmqq9RxhmO5d6Qr3O+mq9/F25buGadM
	 Nl8++/ytOwfmuhlT1yQ8e/GWhGSyHslDS6ju6xBu33GjiJ7ehaVm25d73amrQvLAyaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993567;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:In-Reply-To:Subject:From:To:X-Mailer:
	 References;
	bh=Gd9oK11VPCQL6ch0VEmT0EAbr2yHiW5Yj9/k4U5gfS4=;
	b=wTAGc1cS/Yx+0oCDTmCv/hfOp+g8qBPwZsIrbGRamxFycXtt1PFOMxc7dEnf3e9p+iXb
	 9CFrQ+qP/Oq7+MAc3zpo86StniJsmoNctxQ6g+Bf1T/A4o9CKVgMvhu36Xs0PDoLUpiXS
	 9uAYAQ1VJJzsI6oXYitDS/LdhC0jC+7DKGehVZ3W7pTQPEUho49B8Gb++u/w2HFZutB+1
	 7dJZgmAAzWTU+si0T081O+hsaMDNmoYO9yYaVsh6N6Th0ZZIRkHeNF7rOSlz6rR0Q7Qqz
	 h5XvYQXzTnhNpPUUj89p1XI5SIsysSE0fkn7u9dxc6FxuurWP65+ox3EdcfjaYiitDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maxwelld.cc;
	spf=pass smtp.mailfrom=maxwelld.cc;
	dkim=pass header.d=maxwelld.cc header.i=@maxwelld.cc header.a=rsa-sha256 header.s=purelymail2 header.b="uRi/dvaT";
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=grYUxwye;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9B0606A330
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 12:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F9B0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maxwelld.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maxwelld.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maxwelld.cc header.i=@maxwelld.cc header.a=rsa-sha256 header.s=purelymail2 header.b=uRi/dvaT;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=grYUxwye
DKIM-Signature: a=rsa-sha256; b=uRi/dvaTf7UXXZJ2M2gzs6Huxtszz384RjT5AQ8o8W0oZDWjSjRaNGiMe/4Y25tgiCbnZtqsP6gfc6hw2THYBC54lI3J/5778lsJ4bFJWc11J0P3wM1gKDnJmb/2XZyv+797Kft8F8OaOsmXJhM8AaHLS/fF+uPPyyGS2VKrAdYt0t4LphL4BuojtwJgPD6OyUSFA+HBZSFWvkXVTV3hZu3bk20LkohMcWYVWH4WXBRyG85eZlswHf5fEU16pvIbkHr8sOYOsr8rJMR4juKAJAmDWri9zPeHZnAMn9wmn37MJ9YDS+g8H3PkS5t7nI/czoRHb5jTCt47EnSvlUsixA==; s=purelymail2; d=maxwelld.cc; v=1; bh=Gd9oK11VPCQL6ch0VEmT0EAbr2yHiW5Yj9/k4U5gfS4=; h=Received:Date:Message-Id:Subject:From:To;
DKIM-Signature: a=rsa-sha256; b=grYUxwyexQQba0tPKh4VJ2DdixeZJe0csDKgf18BY4YeUgsR4WDniQTpnmMm0/8H5PFzRNE496EiX5tWm6yRMgRqvT/iS5JwTOq1KCatS+u7Fj7mZmX2DtFEOV9bSHJEIiTsmBXl6ORqtiJ+FB4S0glE17csjMYgCL+VNxW7anprV4x8JYOcAEgcsmjpLOrtv6gCu4R87pZJEBMpnXsKtkAk15vQ3pAFyossKrN+75zlQCcgHg2znyEFbj2pZvYNV/++yMzaYkhUWQrAlWfrp3vHgutFwhc6mru3QYZ6dS4unEfa2Xx4C7DHw29TGXyWxB+M2OSZQd5ZVwEunBUXZA==; s=purelymail2; d=purelymail.com; v=1; bh=Gd9oK11VPCQL6ch0VEmT0EAbr2yHiW5Yj9/k4U5gfS4=; h=Feedback-ID:Received:Date:Message-Id:Subject:From:To;
Feedback-ID: 1013395:40550:null:purelymail
X-Pm-Original-To: devicetree@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1523028735;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Fri, 11 Dec 2026 12:52:22 +0000 (UTC)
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
Date: Fri, 11 Dec 2026 06:52:21 -0600
Message-Id: <DNHX1ONBNKFD.P0VNJ7M3PRFA@maxwelld.cc>
Cc: "Maxwell Doose" <maxwell@maxwelld.cc>, <linux-hwmon@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <tencent_7D5CD8CF7F8B643DF086639ADA8167EB3D06@qq.com>
Subject: Re:  Re: [PATCH 1/2] hwmon: (pcf8591) convert to
 hwmon_device_register_with_info()
From: "Maxwell Doose" <maxwell@maxwelld.cc>
To: "Miao Tianzhong" <3514767322@qq.com>, "Guenter Roeck"
 <linux@roeck-us.net>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261210-hwmon-pcf8591-v1-v1-1-c68a0f3b769b@qq.com>
 <947c659e-f88a-49ba-8d65-cfab70f16378@roeck-us.net>
 <tencent_7D5CD8CF7F8B643DF086639ADA8167EB3D06@qq.com>

On Thu Dec 10, 2026 at 9:40 PM CST
Miao Tianzhong <3514767322@qq.com> wrote:

> Hi Guenter,
>
> On Thu, Dec 10, 2026 at 11:04:48AM -0800, Guenter Roeck wrote:
>> Do you have a hardware monitoring use case for this chip ? It is a pure
>> A/D converter which should really reside in iio. ...
>> I would very much prefer a rewrite as IIO driver if that is possible,
>> and declare the hwmon driver as deprecated / to be removed.
>
> I use the PCF8591 on an Orange Pi Zero 2 to read analog sensors
> (thermistor, light sensor, potentiometer) and drive a setpoint through
> its DAC, so I agree that IIO is the right place for it.
>
> I already have an IIO driver working locally: four voltage channels, one
> output voltage channel, the input mode selected by a nxp,input-mode
> property and an optional vref-supply. I tested it on the board and I am
> about to send the series. I can follow up with a patch that marks the
> hwmon driver as deprecated.
>
> Max offered to do the rewrite as well; I am replying to him so that we
> do not duplicate the work.
>

I guess that makes it a lot easier, no need to rewrite something that
already exists. Let's do that.

Thanks,
Max
