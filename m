Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917207;
	b=2o9WekVUrwRsTtQmfL+qc3jWTzDCdjVhzOy9rLd6XKbF340Cvr/SMmPcmiM27Jo4Z7rB
	 ItkTLNk5a/ayImk3Qq8dHpvyfmM2bca7f4+AumYNUK+733RN3FcqWsO/jRSZHCUKtw5hb
	 TvqGIP8I1IBom8Em0NgfvWOtdUf5A0Rzno//HO4YiK2YMswDYQZe7VuxTWNTBPCK4nXfS
	 KbZzX8UA4vsvsi61p7q67qAQnDXUDW/8Wd+dnnXa8hV9RXpjPemF2SKWq6rDev7swta7r
	 TptX6AWp+h1ed6W+FYmTxEiMekB4DEcj9ToYhoFwyWXe3FyyGZRatCHmdJYCHxJDXxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5eLDF0VJ6V5B7HfKMzgQGqL1KgTT0ZTRS+SVGjtiDk4=;
	b=DIWWgNNKjpSKMV1qPeEHRpIptfJ19XL04/CSsr92o7KNFwte16U7F4Zwrvp6lEKGvgdy
	 YgpvIQrZybAyFzhzG9+QDNWewuMHYEaY7Ymxvfqy64oYlFlbJ41zpvjt5Ui3ZBQvwPapC
	 08oGxjwBkTNQEqS9x1MtyT77a46xT6rLsMj+H9yx0AFrmSrn8dJyPR8xxMa7XNUmWgaHI
	 sRiiXiZ9tBRXFiyowqFcTYzWrhu1JZDkMmWIg8h7NyPDtQpLhkmH/CVvxUiIaHEWT/DDW
	 i/dORKmcEqWZ0XcLCoKONHpfo1n6kD7ncXjnvCOSd4e08QEFbAidJLvfX3Ube5nGuow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmoKS2pB;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F6160A2633
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F6160A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmoKS2pB
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so3378745a12.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796917206; x=1797522006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5eLDF0VJ6V5B7HfKMzgQGqL1KgTT0ZTRS+SVGjtiDk4=;
        b=vmoKS2pB78tETAF1sGwJH/FgzBKfXzq6Z9FYcFWh7HlASAdonKP2aLoujOj4Mw5HsO
         L4BQoDeUaA6OHPs4TeZ1mgNvHSTjNBBoNBwqerTypcEdsbbdmF3eYa+fjb8jo5eIQ3X2
         E/yeWG+diXmaFDB8AqFdjpdnh6WRYgnwUdhAJikaK7272QkDpNXiVCHBPmqm0boQgLYj
         FvECVRvCZQdnFaqiby2D/0lr+vSACp+ioek/q4eEBygGERiEotdfpcqIgC1Nvvsk01RI
         c2QIcHmrfEJQIG1CPvag6hRB3fzVwZWTQpxZAzocVuPErGpqm1GjB8HJ2JwROUJx5PeE
         5luw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917206; x=1797522006;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5eLDF0VJ6V5B7HfKMzgQGqL1KgTT0ZTRS+SVGjtiDk4=;
        b=foSt97bvinjnNqaG7x8I+AnA3UgQZUPJr++zMrjeF518E4P//gLsUnXTsUFAb480Wn
         PVJSILrjbqjUTgQTCfIcT9Wa7UEOZAsUiNp8RVHoWXTovJZt+PODHzonEzcgbjoWPIqp
         5aa3xvCt+zgiMrkYdH2AlfEIt+c0AJ4/W/qaM2cWvvQtNiDXHNFZufXCflByjLa3XXpy
         GbXVPmw3L/rZNInqyWr111J7pZdWZ4v47Ob7mzbO28lacmR/9Cuf7Wfv9WJSFru6SigU
         MkFBw8PmjRTQySCvLQFuC+godJ0ThTP2b9DlBL3gw1kPrZmwaO1LaE1azLRABTh2mgvJ
         +/XQ==
X-Forwarded-Encrypted: i=1; AL+hErFO7NV8BVn2yKth//o1YbK0ZsZCtvAQ1eC4gl7tsETPUZ5+zE39ZMyB+z2/UARsUPOSeygRvf08rY5z@vger.kernel.org
X-Gm-Message-State: AB4q+uGfcFeeN7OkmaZWjeaq0Ct1mvQK847qL1V04dIrCHKHVbGM8vju
	FIzEmEtIMc6LL8Ua+mLRp3kFVKfy5EalSQa21sMEtbpIvDkykgYOoO7b
X-Gm-Gg: AZFdTZf/9tYOgWMgNgjLOurrN5jVicboVilvFo+nEF9KQeshaAr07J2PiIpQX0/6qfl
	aSGPj8djpxvI8s5kGMebyT14WCoq5DsyNvfP+pm9FAdAYKnz260OOSkkpVgUChD+st0QVUhu9ih
	kJ66OgxP1kLMTsaWgr3yOcyCFHdHFpZD+Ky745ffg3uwLDDeaCyYVl5b7qQFqgiT1U13LbFCU/B
	X0SpPF59XvN/jskdveKwczhxRlyoyjSedR7oCG6EEloDJ3p0ZKhMhi6LzQxtInI1VRodp6KOXWr
	yz0BTP+8HspU1ZnA8w3WkflTUThQUMr1JrFlJYPBKf/dPuCYj8ZUc2o0B6xtxL4ON1z2CR/CAur
	f8JlNMwcUDW9RjuBzkO8goBupjG4xg+QtLKmpdau3sEPtbbc5CYgnaqW4bjnTGrDFT9AF4PPfVR
	jc5f5OKXkAf9homij9h5BUNmujTeuJXfDvtnQas70t3gj6uRmrG7Ndf3KnmcCjnOITT01rBznQS
	lGUkVqSv/vFBhykq3JdhMwbXfJFUutCFwAOfuap+pnMhtq+uwY42ZmD6ViheStD1L5nVSqFwVYS
	oZ7YoHkAvtLaA5cfx1bKCFoe5zKlX/DRBWZWiff121/iiwu7MdoLqxYwXGB8rA==
X-Received: by 2002:a05:6402:1c1c:b0:6bb:1354:220f with SMTP id 4fb4d7f45d1cf-6be65e577c8mr3347296a12.36.1796917205458;
        Thu, 10 Dec 2026 07:40:05 -0800 (PST)
Received: from [10.243.153.52] (m-37-0-165-148.cust.tele2.lt. [37.0.165.148])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665c58fsm1810193a12.22.2026.12.10.07.40.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:40:05 -0800 (PST)
Sender: Erikas Bitovtas <erikas99876@gmail.com>
Message-ID: <1c9643b4-b5fc-4bc9-acdd-709358162375@gmail.com>
Date: Thu, 10 Dec 2026 17:40:02 +0200
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/7] arm64: dts: qcom: sc7180: Mark ADSP as non-secure
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Erikas Bitovtas <erikas99876@gmail.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
 linux-remoteproc@vger.kernel.org
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-2-1362e367ffa3@gmail.com>
 <019bf528-4bca-4c75-908e-770d93f421d6@oss.qualcomm.com>
From: Erikas Bitovtas <xerikasxx@gmail.com>
Content-Language: en-US
In-Reply-To: <019bf528-4bca-4c75-908e-770d93f421d6@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/26 17:33, Konrad Dybcio wrote:
> On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
>> From: Vitalii Skorkin <nikroksm@mail.ru>
>>
>> Mark SC7180 as non-secure so user can run arbitrary programs in
>> non-secure contexts on it.
> 
> Have you tested that to work?
> 
> Konrad
I tested hexagonrpcd on Samsung Galaxy A72. Light and orientation report
correctly. The proximity sensor is virtual and doesn't seem to be reported.
I tried pointing the daemon to /dev/fastrpc-adsp-secure instead - didn't
work.
