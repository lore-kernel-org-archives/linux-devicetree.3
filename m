Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797075153;
	b=V191f27ePU/FNIMgs968uVAGUw9LzKSmqm/NR+JLROIOZdarhBeRT5Nq7YnNiGmcywPZ
	 9j8MAe0K8JVk0uTzZ86bB9wZ6UEzmZ6wYS7B1URLy5iyRojd+mn0+OTfL4jvmfXptOxFU
	 7yci+Kvx2TvUr8RlAd64lESp0f9GewdelF1LKoAECJPa4I9b7VI0JynIVSTjpphj/HErf
	 FN2RA/X5Yt4Uykq2AmDac8RXI1BXUsia3pW297/u1o/l2uptqm70ytaRaGlch6iSFJIiU
	 orFu70Ohf7QPlLsOF+DjU2L8hitzW4gm4xd0mFUmyznuBeriO7B4hEz3gEQw/PjP9pA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=M3w9kHiLJhwwDUcS60RdHONV76SkoH7sQNa3/kT5cB8=;
	b=tDTpfS3a3EnzZ+57XehjYkTO9KmWuszwe9XH7DUURdyZifwAL6jKXA2ToLlTgZqRmpBC
	 /nm0rnTHUo3Ya1E58izrh7+w+PrJO8aAynDPTCgl3KKaNzPNiu4JtvgYrCf93uRirDjL5
	 UwBnI/vHY0g9l3QMZwQTZmdTLnqTgE2lDPKh0kltzHwdHntww0Z0pxfdOsnvLmT81UXoK
	 CB1U9vuQWuuk1XSAkuR8ICgt7+POcm07yAZ8UdgeLxsFcDJcMqbpwS6sUAtnqum1ZZvwD
	 IzH04GsYwPXaE2qA0Cq1tG+VnCZFYl2niYC1n4ReIADSf+nonDU5MLzryPV51KArVpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AlmQGMMl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CDE606A32F
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 11:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9CDE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AlmQGMMl
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso1210421e87.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 03:32:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797075151; cv=none;
        d=google.com; s=arc-20260327;
        b=KVRwEr488yuA+UAvq9HuUKTsx3q6fRmm44O9vimr6DA97/N038BdYD76Z9Ec0zr8/l
         uG3aZzEEC/GOea3wbxkmzSQ0TpcSsv9s0i0Rkbb0WJ0P81X+XCI650kct+vQc3TAzTkp
         SOhVAxkdgaDr7W2ZrTPokRNO6+794ah3t4MLd1+aekf6bFFmk3OYoBVhaw4WO7hybz+6
         OM6/8IPD2bV7fNDrpjnNYOhX2qSexIjvefv0zJamtDZN59+gwnz+H6yP25djOpWFgQ3w
         Jf7/Btp4j8TcayQS28lKUM2HgDdu6HK2IfaDI04eVsEeRpVN6zKpln/IxCrDnWXlg2rP
         wc+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=M3w9kHiLJhwwDUcS60RdHONV76SkoH7sQNa3/kT5cB8=;
        fh=/vGRPEwLn085bXtGQ+mXzoYhrTdUXzDOIFg9ElxRZPI=;
        b=YXcS5rEDp7azQ8wbawDSOF3zOJjgibcefLmrYT8rTA6gW/QnYbmqA1jcIs7nPsrDW+
         egNWpj+8l0um4wjVwDH848tIxEImMvrHCsPYrpwvS+qkIE4InmAObC+KOyJ1wkNicmUw
         00Eo2YgL3h7/dRLtW3uLNWuUKg88fUZLY9uODDlNNABziaW2axPZ6fiXE2aiHngad8SC
         RFqEa6hDiahXxiWlrlfpA96GTehd+JcvfeRgLaFy/Vb2faKMmbBQtzAUmKbYOn9V81Kp
         PobHL2Nn8bulEBDi3zWzKQMPmUlM8vUBw3j+p81UHo+tu0VPHph6PKl7oGaPCnli21Hl
         IX+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797075151; x=1797679951; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M3w9kHiLJhwwDUcS60RdHONV76SkoH7sQNa3/kT5cB8=;
        b=AlmQGMMlv/+XSM7AdDsMuRcf/7kNyV0g9DWqBm+2ksXXC4HF4P4NzQH/u4Jplpo2pf
         Vc+XRvXsDBIc03Fku82n7BAOmS7OoC2ECc1yBLAqlzYOLxJNDh5zED1iKCKMqSOZBgJu
         Wkqr/Ol4JayeQ4BT2kdT1eRNLPFuaTwyDSMSqUBvIV2SyDxtNcZp1ZqrxuadIZ5AAB/n
         KC6rlQOz6H/L4PqvpXYti1hraqTaUYvWLG0zTNglZEdCIrSEEN77hnEUtHP0yoozOUDq
         xtgNJ25uO23vPazqYKMKHPkqtcSnQ88dKfKP2vyBVn6qEp67ElPXmTYbN1mMj1umgnfq
         /Gjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797075151; x=1797679951;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M3w9kHiLJhwwDUcS60RdHONV76SkoH7sQNa3/kT5cB8=;
        b=IMl8df28tiMEmUncOChPMv34GUzsQUX5vLUlsxaKBRp8UfXCdEADW5hAz6/aDR4HUX
         rtb/gcpz07lXTFtPGQrHqguHkiOgEB9YE3y6/7jYq0T35/xrcV6YhYycTY/baAXAv1iv
         aWnaB3uyzRGkdQkmCb+13Fo+9hhgbLW6SWNCJmbgJDm2Ghxe2gutvA2QRBR5FYOc4RFs
         6pDMSw/p6upvnyxqZlUVD5SmnGv38ZPa8VIzjoVufFh0UreTIBLf7rEadWxnoIh81DZF
         tllpFEwZeZn/pD28Z2F8ZYhdSei20Z2i+iIY2v955NlSoLSDXVL3QT+4UDOkXwm9cszW
         UbXA==
X-Forwarded-Encrypted: i=1; AL+hErFGH3lxoBZN2gSK1j6YyP96ODevoBT+oRMq4hmRRn0DcGcjCNJ0eSs0P94TSS2j0Qf6xjr+KRwPdv/R@vger.kernel.org
X-Gm-Message-State: AB4q+uHqIYYVroQHtjSvZ8RvVGwrC1sA5DWHF4TpioxRHTFlvBZet5k/
	PBKhnRSLN4Yg48wKL2lf0sk6VN8vQkWC9NAA3YMkPJYcPCrWSYlR5MGwt7i7Gf3VasztVvS2vKL
	uJ0NCS3d/RVhlJsyapXXMRd84WoKmkY0=
X-Gm-Gg: AZFdTZcYCNkZ0EPTzya9FT4yRQvhEhlzFz7rrrPjUEe6hNwXphEEMpIjSnS1PFK83Ko
	R37PKpj7VW01OtOORNvrDzImJLbrwkmUqKJfnYslkrG9iG+T6pESHKe4dJ9GprGeBMhJ/ML6xgr
	OGe0abBTN3zAIoRwYDD+D69ivj5NX8L9SSVKDmZO4bYSj4gPnhT67lZU7Lz1+GLZPS8s1MdFHEK
	ZBf4EvRgdoWn9bNWxUboCq2a9YpwEq+0WjgcHO9YTUICzVr+m31fztUcD3CUFsVFVeyw19lRdyJ
	kKC8yOonCL/06IlarXteuytmE/tGXVWTsPKiLmRRxgLy0XBct6Ir7n97B681hvJ3KlGExZ0ypj4
	Nx9viBLtWPNHhs1e142BOvyXsI2JaKk1tqCRKjbIHzyEMw2qrK/xlCItw31fF
X-Received: by 2002:a05:6512:32d5:b0:5bf:e241:cd4f with SMTP id
 2adb3069b0e04-5c51891fad8mr161723e87.32.1797075150836; Sat, 12 Dec 2026
 03:32:30 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-sdm660-adsp-proxy-rail-v1-1-b91784c69623@gmail.com> <9450dd2a-f4ac-40fe-a0f4-87d4da19cc36@gmail.com>
In-Reply-To: <9450dd2a-f4ac-40fe-a0f4-87d4da19cc36@gmail.com>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Sat, 12 Dec 2026 08:31:52 -0300
X-Gm-Features: Aa3M54qe3Ji1QsEo6Y5hsMRg5kB7vJrIHbjO-G4U0bVcYZCxYn8OdmysA5ZYT_8
Message-ID: <CANxzQdEG89aeO4G-K7hvKsJ5YOhy8mK8g3epfF95N9ypG93fOw@mail.gmail.com>
Subject: Re: [PATCH 1/2] remoteproc: qcom: pas: Vote the SDM660 ADSP's power
 domain while it boots
To: Nickolay Goppen <goppennick2004@gmail.com>
Cc: devnull+fabricioakio.gmail.com@kernel.org, abelvesa@kernel.org, 
	alexeymin@minlexx.ru, andersson@kernel.org, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, konradybcio@kernel.org, krzk+dt@kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-remoteproc@vger.kernel.org, lumag@kernel.org, martin.botka1@gmail.com, 
	mathieu.poirier@linaro.org, robh@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 10:44:58AM +0300, Nickolay Goppen wrote:
> I've already added this in my series
> https://lore.kernel.org/linux-arm-msm/20261114-qcom-sdm660-rproc-pmdomain-v1-0-980f956e5154@mainlining.org/T/#m854e5af51a0bfede1a27aae53b9fcdbd1d982682

Sorry, I missed your series. Your patch 1 is the same change and was
sent first, so it should be the one applied; mine can be dropped.

Patch 2 of this series is still needed on top of it: with the driver
voting the node's current RPMPD_VDDCX, the ADSP on my SDM630 phone
still times out on a start after a stop. It starts with RPMPD_SSCCX.

Thanks,
Fabricio
