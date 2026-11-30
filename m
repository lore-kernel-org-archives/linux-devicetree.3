Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035054;
	b=hqC3FFFI2mUbyoK2p9FcmWVyFDU9uGikxfqqX6iZME8OuTe/4AsfUW/U0PhtxOUNSbbf
	 hJf1PyGpVYkZiqLf0FA+L1C3t5JYDZqsHCOzG0fl6Ac1aaL5wZkH9xWkrhko4wCFsT2mS
	 d8dqI8jK/xZGxTKTp4pWHQxomAS3XCp3VPPgn9xDh6C17TpnHbCm7kmmhxNFPbXPdI4ka
	 4peqn0F29VXdH2YMWjHOFVs0v5mHVgu4DSXa7Bx/aQGvaUigOzp/KBrg+xshiiKJoevRy
	 DQzdakwncG0KVBb9lFyolie2Fu5879IRdRrvRd6cFCxxyGzwi3bj3Ru99vAQhLJOBQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
	b=5cjyskn5V5R5sbUx5rsi7m6L4zjUejW5WGRdEq5DPV1NLfk67GgwMi/zOMtJNznWvdI2
	 PxDn3vIJ97fCKcRJBuuaqvuDhPDIiPPSUey7+C+Cr375a4d2gUNlZ9nC74V/wb9X3vq30
	 Cnab2pc3mg+trSroyFUxG/oMtn22OgppB4GIVEBEfxvOke5+DjjvzCgzOco3Fjz99q2kU
	 AFZbzyuOPKDY0+2Yiy6RysTaWc5pTaJkgGjyD5YBBhtOpW8uY3kwlPMTM3uuae+Sse0xA
	 mt98qRovHbiu0nOWMO+NOTowLtSDo0qHhn/37BMwszDkzXkD18PB4OP7SswRAOz+KTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BYI+omzH;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE743606A329
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE743606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BYI+omzH
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so92762365e9.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 02:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035052; x=1796639852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
        b=BYI+omzHkVFM/G5Z64YbRQFULtQJ3Mcwr13+yvEctRTDcKHZNnh+FYP2jhnw3ATwXT
         BiDYHImI/DCrx8EM5T5fSw9anqoP8s7HFa8OhzRuA/IM60VhQe5LBa7jSREPTnnmQbKS
         MpTTs3Edqfh6tpQtQEjtH6ux8IEvf9NtSCv/4p+03zzpUo2scb6w6OY9sSqD855kvvK4
         6oRtsIYA9QR+bbF3oDXdqhyyFvhv2LSL8+t1OK7xHpk/WLF2X9h9nR10MNwRKo3qhg6X
         lUK5zy9asGEH4zXqdCPsSZ7c8sel0Y48GICv17O5Z9Q0RjaP2BLHyfGGflFcwdgpZ3W+
         QnRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035052; x=1796639852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
        b=CteP9AKlCs1Hux6g3htUs0mQ6ifgBdMfuGClZghh3a7v1IIzjrrVreshJJUmVN/305
         pIoj/4nUbYfpTTNFIfFT7GCZ3ZaSORZFIUvYp7aJXK/aJ62adGbjNB9YlpxEsMQuxokw
         4Ws81cZgsaSEVKBsy+CXiW8cdwgTMya+BJQ3ASXwGLHnCwdK5sZyqusuhXkcppDGvYMk
         gofMCtSWmjR7YwQRqULWjjb4lMccZyLXDtFonf/4g5jRWnWJfoxNh1HvVbsg3ND9NnX3
         c2l7X6H3lmDQLwppFrF5e4NVjpWEwy1/DHwxpZZrvnI2xrtD7ahhvIbAD09kpvC5ihh7
         gipQ==
X-Forwarded-Encrypted: i=1; AL+hErG+ziNCmvjw5KJUnWTAOKpD9+yi6EomTw9QkiqSaBZn1XLu2SvJXqR31g9srZG2FiOqvQQVWwyRrBrL@vger.kernel.org
X-Gm-Message-State: APuU4Z9O3gYirnU4UR7dH20mJl22F/QE0g/jz3UYnboNo371BE6a+KVk
	VoWYKwYOEqj/mzFGW7JIEHINivFCLDV6x8ByYrdMboyQ+9j8g1CgTM2q
X-Gm-Gg: AZFdTZdQ3GHrnqxz+MfMTQajmL1SbrZUh+mZLh8TmWSV7Q7QXz1CnpT5Vyp6UU2MDM3
	vueCXEFxFDlsrOmHaQuShUoHe1MSRHDvHM9jVZ/ovrsODKEJ/YERD+gVWp5v7aLj3WhmlL/QJp+
	594DzqpJsj6RVGM0WwMjH33Ed1k8qroaqw75D0tAsLFTAWascXdU0ai0F3ZWAaYqZUtDLiIrMPu
	WRH8TSeKyoEiqa0OC+VvFbasphNFcYwzw+AIh3WeAVHZG+fCsLhrUdf6HasP1ghAzw5RwSay/3q
	XT9lsTzTsYrn9tVqrHYdxh0i2w4jkqWEQuxBvzWk4+cG2S8tKatf32zq2MMy75KYkSwPMy2KJ80
	m6hrmEu5NWMbGCtp6DL6Mrg0aEx/STdNYSVLw9ak/nklIWtOQt1ZziaPFKGEdQJn45GTlm+3nuP
	YPPEnFrinwCRSLHFvL3jYq7XnI4XuXJgfcSXxIaXjRAoTsPOvDOo4Y1N2jIpDuI02grd5lLKPLl
	qyyZFK/+tItsH7e/ucpSVcu5UnBrVDUJqMb7Pe0BJsTsBBz5mYhifTzhvVPIGZxgk71oVWfeQtU
	ltquDFXbx4/6A/wzXdMGqwvo4Vk=
X-Received: by 2002:a05:600c:4f10:b0:4bb:60bd:5398 with SMTP id 5b1f17b1804b1-4bb88804d35mr750895615e9.10.1796035051785;
        Mon, 30 Nov 2026 02:37:31 -0800 (PST)
Received: from flare5 ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906817ccsm578500775e9.5.2026.11.30.02.37.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:31 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Georgi Djakov <djakov@kernel.org>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-scsi@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v3 14/14] arm64: dts: qcom: Add Samsung Galaxy XR
Date: Mon, 30 Nov 2026 10:37:15 +0000
Message-ID: <20261130103715.791471-1-lightofmysoul@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
References: <20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com> <20261125-halliday-dts-v3-14-5c8311c0b70b@gmail.com> <87280d80-9047-405b-8dcc-11276d34d2dd@oss.qualcomm.com> <20261127231445.3623202-1-lightofmysoul@gmail.com> <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Nov 30, 2026 at 09:40:08AM +0100, Konrad Dybcio wrote:
> Do we know if all of these revisions shipped in production?

1. The vendor firmware has r00-r22 and r25 devicetree overlays.
   The bootloader selects the highest one that is not above
   the board id.
2. My headset was bought very early. Its board id is 24, so r22 is
   selected.
3. The r25 overlay was added in a firmware update (I610UEU2AZCI),
   about half a year after the headset release.

So, I assume that only two versions of the headset were sold: the
initial one with the Sony panels (rev22 overlay) and rev25 with the
Samsung panels. I do not have a rev25 headset to confirm it.

Best regards,
Stanislav
