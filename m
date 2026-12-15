Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797374789;
	b=Ec9BpGHpTwmpxAQuxdEwFqq4Uku/AFxQlyWONSjowu5cIYxNu1ZSvn9FbT7AHBPDG9AY
	 VewksUPtC8XY9Aj/TsNJ7y4vBfRh36t69WY/6E5CNsfHGSYTRKmG4SgBRy+hMJhL5vPbU
	 KhLi1F1rGN4UroOI9SINvJGA8bHEgjmX5DxMX/ehZ2tItMSqofc74t4O+G0/JODPYLJ/h
	 ziBJPYixZwV+iuh2UDolMaU21wSdyZtmaPdcHIGcDYqnNUJcXjo4KRX1Ko8cboy67GiLO
	 BE6iU6M8J0UpDHs8NfKVvo/5zRk1JphjkFC/Rt6V0znQD3mXX9y55rBuCRx+CioCkiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
	b=EhcCEkrbjWuPj3SP7Rfi9Od3UUJgLd2/6sHIXzAl3BlZ7Hqzj/7piSteJMliqS/vcdTM
	 4ueG0vcpxnrIXcm1VtL8O621wP3bsgoUbnjQSbHvintt66RVi4dxGgAGLvGxtfcpeWQMg
	 UjH/eY/EXc5Vg2sO4IJr6AXsXUpF2/gND6HjLglzCpyCWlnDk/AJgfVMd7iwCRAOODLFR
	 6ZXIX3yyytx3AAjJEEF4T0fMlVZTUqLTPZ4WEYP+gHDZxxGhddkc1I08ChJPcbY63NAdb
	 7rndGPyLjhtka95UbccBh8btEvPDrKsPoMa2DLx1tBiB7UWsyDrYGZUGsXyoBgO5PmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nnce2NG3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8BF6606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8BF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nnce2NG3
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67bee1f693bso1012193d50.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:46:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797374788; cv=none;
        d=google.com; s=arc-20260327;
        b=CZFrMQlNDDZ6yaigKQAsAKh59VvnPVFnhw92kH8Q4xeLMCy1o7lm1XdpNHtXJiwKk7
         jIMjLT3V+ilENkbcZusIFT6HiTaM2Ihzi67ZjMDBCLTNv0LNP0L/LBDf3tIWjPFUrpsC
         yHnUdOIns1YOR/ZvGRA6UFuPeCVjIoaNSaJ7jNfaxUMTQcILc9nvgIoMGooeS0PJZBYq
         YrDxNNdMfNAM+0KcODAEmpi3Ee4EJbbqIc3B4LxSYCLWhlyEFmSh95CupUTT/F/xajhr
         RMZtxoCkJc1kPgz3QC3JAp+oe7H3/exu/IiHo1Luq6QtQV6+GWNCUwwDoTzZzjzVR3QD
         gcow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
        fh=p8e8lkC3RVvV8kTuKJ9i8E2PSK8NnCaur91WZ+R95Fo=;
        b=KVLreO6PGgRtBg0f7EnK0iwQnoKmivdJWg1nDEWEwbW1Spibfpon4hlS5Wx7T5Xx+8
         TTJdBDH1VT0zINks+hCrLe938EtKPadb8PpmYIhgLTKcYRfL8Gd5UZ1X7/WwiZmgt+TZ
         1Hrhts648FQxONRiU/LDTI3WdcD5QuAlpCOaw0RLbaIuwgWwUWXYr98WRDO9ra8d8xsB
         ruFo5aL30fvtF6ZYwmXCk8oU1lSrOKUxv1M+LhZ7SusEvSpJTO4DNvaeedi/oqeG2Yxq
         gcBwr7QVAaqE7deMheYgubOHWr6f54QQgBMPA/MhQ/X907o4rPNbYro/Nk2sSvyq5a15
         lD0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374788; x=1797979588; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
        b=Nnce2NG33LtMraOG7wi2LLv7RGVujbD8wLAET0vDhbT9UvJ/ydZwS5EI8U4sKEqsNI
         128GSQ6zuFfVm7QD9qf7DoJbSyLEBog7Qw1oTiITms0LJnofK9Vt5tO612WBYFUZK0zM
         vq72AZkhttbybYD+rNOcTqqdAnNoeshMYakvVL+0NTHta8XjqOWHyfp+hzsZWb5dagQf
         iRUi7iEqIgCxhKvw0Lyzare+FbFEmjh3cSA49mN60F8iVI7sQuby99aC9E2C5FZtTzwV
         H91STKTwmkbjy4pKJggC/CTbFPjQs9vzfCEnzO+3CpLEHJHzDalqdgDaE/gBMawoLmqj
         92hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374788; x=1797979588;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
        b=Rm6LKxMUWdDpCQq1yPIpvt6JNpLL3tk4ERKQ4Pdyw1BAJaQp8HOltNXJOvHJHoT3HO
         dALJA5XknyscX1+s+Cpmo0U5KPL56NWNmC104QiDI2fJ0Mh3Ke9I2YfpEg1AHDZRKPY8
         +R2Kxy92WzyHkyvMGgWNM9y+vOgD4f7FIbQnxYvqXwwAaJefjwtzLzxdPy0hgQ61C01B
         IW4+iT0fPCbIE9Lc4y6lQt4HMpjfq8zXhAnW3LWLFGBOSTneclzQKHwt2FPLshw3Ctfg
         8hPGrCAWLFFnChiWWxFm0dJaPDzKz1ZyVtvfUqVQQ0+aUuFsCNpUrfiItcfi7z2fbFio
         muHw==
X-Forwarded-Encrypted: i=1; AL+hErFJum2J4Ym0zRK2HxNfDQtmeBu5Qnoo7wjuDQ8bbMkXeM+ijN2r724w/qsQZMxHLAunAxJHipUVf3w+@vger.kernel.org
X-Gm-Message-State: AB4q+uFhae/WnVViVWqaANdjjtUUkzHIOFv2BqhxHPwVMlfEOMqfNUHR
	J+qApxEPxzTszk63V8r/3HAun4VgxFdvfpiZeNk3Pp2c6n35IsEEgbNzl0OIG+j0gM2I5OARy0r
	h1THorTzaoMbJsMeDHMKSpmUwWo4FTBs=
X-Gm-Gg: AZFdTZfoupi0OiMvIqNhrYWCUhg3eUr1TIRy8ZsCNKRcCIYTU7epSpcWl4fFXJOinTt
	d5w1kIkpFBArb/ErHhG5WswnpZD7YV8bgLJKg70NHkKF24vufax1RJ5SI+WYfQebuFvkSuRn+xM
	k1jgsYmI38U+1zcUYIXJ3yyVV7G9ha1OQK8woTNgughshE6hjG1hg0WYxvz+92boxeXdQ6/jrY8
	+HSU/WPV2A2/4OplRANuALP07X6ppsmZtg84L0Wkb0s3q5gXUgo6paB1F9MyaMDaXGgk0QkNJJD
	yjn4lE2lAna1JybFirh9PYQA7yvO7oHmbMGo6EoQ/Gh8ac12M2kSqD+1aFpE6YAiHdjU/c5dqIx
	UzblGBiQaXMg91qQkawr84iV35qYsl3YoWWsgFbjIy+vYMxEd2CIh6FID5VRHXhjD/TvJ+WtIOE
	Ka/P0HqQ==
X-Received: by 2002:a05:690e:47dd:10b0:67d:eb6d:7421 with SMTP id
 956f58d0204a3-680a45206a4mr191869d50.88.1797374787849; Tue, 15 Dec 2026
 14:46:27 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
 <20261206182304.105150-4-prasanth.padarthi10@gmail.com> <20261207-tweed-excretion-df315bcd8634@spud>
 <CAMFFDGi3TQcu_hVQ14oGzUjPEU4JUwvaz25jfQLXvvHeT=_2zw@mail.gmail.com> <20261215-handclap-choking-96fa99fa0ca7@spud>
In-Reply-To: <20261215-handclap-choking-96fa99fa0ca7@spud>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Wed, 16 Dec 2026 04:16:16 +0530
X-Gm-Features: Aa3M54rF5_6tZr_XJSdDAuvhS26vbrp3uuY4ktxxk0p8tO3mKxTyHqaDUVmkJOs
Message-ID: <CAMFFDGh-o53xgBtgikKpHm4B3NE-cB2aWcxgpqixmBpcrofcHw@mail.gmail.com>
Subject: Re: [RFC PATCH v1 3/6] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
To: Conor Dooley <conor@kernel.org>
Cc: linux-remoteproc@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Shuah Khan <shuah@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Secondly, this is fine to keep if there is a user and as required if it
> is always present. It's actually preferred to be as complete as
> possible.

Thanks, Conor. I'll keep aspeed,scu required in the next revision.
The current lab driver uses the SCU phandle to control the CM3 enable
and reset bits and to program the SSP DDR window. I'll explain that
in the binding commit message.

> That said, if this scu controls the SSP, does that mean linux also
> should control the clocks etc of this device?

The lab driver starts and stops the CM3 through SCUA00 on the
B650D4U. Those tests used the board's existing boot-time clock
configuration. I haven't established whether the SSP has a separate
clock gate that Linux needs to manage. I'll check that before
finalizing the binding. If Linux needs to manage a separate clock
input, I'll describe it in the binding and use the clock framework.

Thanks,
Prasanth
