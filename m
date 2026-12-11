Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956086;
	b=XB+dsiShaAr5O41sNhUvGCVJXui5AYFG/8fxdoJhupy3oaUkeLLTh1wujqA9MCxZgINz
	 VQEz9LtphMMMpWhyTPRjLY5cFXTtlPRzRKfp0l1GxjhuM/inL3h7iQjd33eqkUNZtCPa2
	 9vaiTJMb9HAeNEOSejyZY4PpK1FkiMCw16voxD28IwsbFLv+4SlFr72MtnmVXOPasT1BU
	 ZYYnC/R4E1cQPEWh8t1eGB447L3z2gA+Y7zhSxsVMxkk667esmPtKpTfk8c9P0BlsOdCi
	 9fo+t88ot6vSFlZOmDu/5+csZEpCsecirW9V60i27qjFUJ52Xb0ZbI+H5mkJ0XgShxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956086;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:In-Reply-To:Subject:From:To:X-Mailer:
	 References;
	bh=68OLgqvk6extGiyDmn7a2hiFL4fxKZ0jU2j2XPje7Rg=;
	b=XJU3XHHhZZUhviViMbcv4CzMYNSC/PBH05mU4pZpwILBxZYg0mP1Cct0Vph5SeazNZTv
	 kRdvaa0bav3FD3DdmK4JCMlz4aopRndaPKEnv+rK6yHe8HiD6x+wB6tzoUYQUZSfPcP9E
	 g1+KB9iWz/tdNJSHjs4v0OceOdGnfticpyqjgJNQIe2P57CL1Si8UfTR/LeSjtlXVxI6b
	 fEhBO+fjX5K0UXFRMLQlpzgA2P5QYG9ioYGSHy5l6xDpRnGWjhWJ4ywHIoSn8jfyyZS4s
	 SPkUfyGomvHjDTk3ShbDc0H186JFgXAbFlK3CoRr2H1rDepd+jp1ig1zbC9xW+FDA9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maxwelld.cc;
	spf=pass smtp.mailfrom=maxwelld.cc;
	dkim=pass header.d=maxwelld.cc header.i=@maxwelld.cc header.a=rsa-sha256 header.s=purelymail2 header.b=JNsFG15Z;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=wIDZoica;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966AE606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 966AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maxwelld.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maxwelld.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maxwelld.cc header.i=@maxwelld.cc header.a=rsa-sha256 header.s=purelymail2 header.b=JNsFG15Z;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=wIDZoica
DKIM-Signature: a=rsa-sha256; b=JNsFG15ZWwFkKh/7tp22bP7HnuwGv+Nf3A5d1FJI3v0qeu8xg+fji9ATUO8yakLMIJhHbvhoiJ9kTDTsCuEE8ZjbzSH+7QmQ9pFQrcIhvfq0C7jXO6CA9rcIXBd9JiHlZHLBPWvTlM7xGr/I9geCkTswNuQ4nDVnJytSq3dnZDZN4CJs74E9U3uDEw3SgRcelYYJvmruYKRHVKH3p91yxY1zi60HFl76ixtoqDb+uMGhDaYRlB86D6eWAo3DL8bj0fon8p2x7wgrY1kw4/C5AkGEzv8fHGvDAhgdecoEJoIOItwT0B4qOXTLmm+PKRxAI9kcXo13zRSaO9j9kUJliA==; s=purelymail2; d=maxwelld.cc; v=1; bh=68OLgqvk6extGiyDmn7a2hiFL4fxKZ0jU2j2XPje7Rg=; h=Received:Date:Message-Id:Subject:From:To;
DKIM-Signature: a=rsa-sha256; b=wIDZoicasVn8dUn32wE0opilHVyeHLbsYkvBJV91SPRp3W9OQu2FrWoydclhBFPjPtINXLaD7efP022RmyYp/2FBD+w35hOek4NqpQI5WrwEKxLFfYre3i4Z3r6xx87gUmGRQRC1g5oJFZqhPVfYVTLfLeL7uZzbtXVwlrgRWTqCYwzFuO5M9GZ5cKMBaDz12ni6A9o+HiMNWHOrA0kdTh4ViqwNK1Yr/x+xJW5NvQ/Rpaf4CUcZizqCjWNyQLol7l0ZworJEqE5oks+06Caia3K8fMVO2tjU7MQdVNq/jMDHgRwEjopMSV8HM6ylQybJ+yHbpLn7obEh4nU2S5xTg==; s=purelymail2; d=purelymail.com; v=1; bh=68OLgqvk6extGiyDmn7a2hiFL4fxKZ0jU2j2XPje7Rg=; h=Feedback-ID:Received:Date:Message-Id:Subject:From:To;
Feedback-ID: 1013395:40550:null:purelymail
X-Pm-Original-To: devicetree@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 812241777;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Fri, 11 Dec 2026 02:27:32 +0000 (UTC)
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
Date: Thu, 10 Dec 2026 20:27:31 -0600
Message-Id: <DNHJR9WACMLN.3M4CPHTUNQF8L@maxwelld.cc>
Cc: "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Aurelien
 Jarno" <aurelien@aurel32.net>, <linux-hwmon@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Jonathan
 Cameron" <jic23@kernel.org>, <linux-iio@vger.kernel.org>
In-Reply-To: <947c659e-f88a-49ba-8d65-cfab70f16378@roeck-us.net>
Subject: Re: [PATCH 1/2] hwmon: (pcf8591) convert to
 hwmon_device_register_with_info()
From: "Maxwell Doose" <maxwell@maxwelld.cc>
To: "Guenter Roeck" <linux@roeck-us.net>, "Miao Tianzhong"
 <3514767322@qq.com>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261210-hwmon-pcf8591-v1-v1-0-c68a0f3b769b@qq.com>
 <20261210-hwmon-pcf8591-v1-v1-1-c68a0f3b769b@qq.com>
 <947c659e-f88a-49ba-8d65-cfab70f16378@roeck-us.net>

Hi Guenter,

On Thu Dec 10, 2026 at 11:04 AM CST
Guenter Roeck <linux@roeck-us.net> wrote:

> Hi,
>
> On Thu, Dec 10, 2026 at 08:24:21PM +0800, Miao Tianzhong wrote:
>> From: Miao Tianzhong <3514767322@qq.com>
>>=20
>> The pcf8591 driver registers its hwmon device with
>> hwmon_device_register() and creates the in*_input attributes by hand on
>> the i2c client device, so the attributes are not available in the
>> standard /sys/class/hwmon directory.
>>=20
>> Convert the driver to devm_hwmon_device_register_with_info(). The ADC
>> channels are described with HWMON_CHANNEL_INFO() and their attributes
>> are created by the hwmon core. is_visible() is used to keep the number
>> of exposed channels in sync with the input_mode module parameter. The
>> custom out0_enable and out0_output attributes are kept as an extra
>> attribute group on the hwmon device.
>>=20
>> While converting, check the return value of the initial control byte
>> write and of the SMBus helpers. A chip which does not answer now makes
>> probe fail instead of registering an unusable device.
>
> Do you have a hardware monitoring use case for this chip ? It is a pure
> A/D converter which should really reside in iio. The only reason for it
> to exist as hwmon driver is that the IIO subsystem did not exist when the
> driver was written.
>
> I would very much prefer a rewrite as IIO driver if that is possible,
> and declare the hwmon driver as deprecated / to be removed.
>
> Thanks,
> Guenter
>

I would be up for rewriting this for IIO. Anything to note about this
specific driver that might make this complicated?

Thanks,
Max
