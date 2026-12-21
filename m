Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890152;
	b=wm4K6RjK7kc1VBEvaA0It8yG2f+cpbNJdkO8ZT++NE+4z9CsyEGHDYFDZg4gEjX/8Mpw
	 GcTb18eThIRDFqYqb47U5mw5hSBC0DNXoSQ4hMKE2bnA+5PusMQ6n+VpPYglzuOc3w8cq
	 sFAljxNaLd0Ybul2nyAMAc3upHyGiHp9HtQmwc+32p4FpjBHTIcUP7kNn6t4Bh7Dyzoq8
	 kd2uQMOZoeTuOCpwbtYotnFqNiUs4hwxuh7vKhLJz0y5Mu2AR80XaYIpz0KmItw8//80V
	 CAJ833LbPp/PTxqEZkfO7dYnplW/T9rLK3G+8yh7gVwI1f/JrQepvo0g4XSDYC93YhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AIoE220gBtKIrnqSM8Bsaj7/xV+j3xKkTMat9Qq2gKg=;
	b=HpDS49esw9tYOqefD5ucyPTQIJI7nUdQlpnOKO3ivxES7HsDdVTzGcSjR1iKRV30xw8W
	 126lztzxBsoCbmRSkL65xCegYW9fsLK1zIpmEvLb9SW2iIW3HlZB5YQHQIGuvnUJbQ5YG
	 toG4LNFELAeBhSlUg5USODg1wkqvuj/7uixa0uw7BWCZAG6SIoj86GdXsdM4+MclCEqfM
	 9N0MqhcXKE5sHMAKeFmyGNUGaGMsBhSFezLP4SJgu3pIeilsxhbN2i5LMxmhBnWtX6ZO8
	 FRsSfItM4hEVYAiB9W/Dqz7VPuXE+QIRO3H3ztAH8nSiadZPbdtRsAmfKreC7bucO/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kUV693PT;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD20606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 21:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCD20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kUV693PT
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso135832a12.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890150; x=1798494950; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIoE220gBtKIrnqSM8Bsaj7/xV+j3xKkTMat9Qq2gKg=;
        b=kUV693PTG9WiHP4893NYh+2iOsowQKXjUYkAVJGdebPUvUeZCyqJaFyw/y9DIcHZTB
         TbZcxSROD10W8hKtdwQzRwKqBmAO/sIHiGAr/B38N5Yg8LscryTJhFetELLp9n96yMIr
         ccFh82H1updj5UQVruxesirxVOFoIRVahqxRYzo8jBvIeekM5QEBP+Vp8w86LZIsyGAZ
         Rpz1vvoHOQeVV8yof1RPs/O714ivj6GjP/xzJD6W1u0gXW10H17m0lYWN76UdrpMlyW6
         LIK+mVYKQ/ufoJ+rTQt38RbJzvVxHSOkiwwTKIMKq7dsZRGrwBjE1cIdDX2tIGRf5c6c
         3orA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890150; x=1798494950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AIoE220gBtKIrnqSM8Bsaj7/xV+j3xKkTMat9Qq2gKg=;
        b=10CUNiM9AUoglO1n1JmDjbWtvpZDKnnF9zp37mc91HCf4EefR8MggOXy9jIdznE5gB
         +VfEjKvVSrTkRrLygmaVLqG9PJABVwmH/Hakb2IR1zuKmuT2L78TpaT47jF1iaG8AF2o
         4dF+ex9urEhPt8z/2olCJVeqhYekKwQL06/tHD4Jg2M45NjXH3vHcO/5wir9XIo6Yqp+
         s+PlfOG79XHNph9vSEG9Xp0gvpPFxiTGb84W1CIE7GFZmPlcpuvM/j3ltT+umXtxD82d
         D6xvVoaIwK9zFQO6YyOnqWvUsTsaMVvke5no+D59qbUFODazm6etRXuzofOI+SNMEocn
         kawA==
X-Forwarded-Encrypted: i=1; AL+hErHWjDtHoqPCCxima5xXK/MYHYw/you7coqoPB2dK554eV9GRWn8lUnTqb+g4QGaQZxphj3r+G9akJcO@vger.kernel.org
X-Gm-Message-State: AB4q+uHUVwYoXSmmE7HKo9qkPNhmhKcOxD6miWgjhV2XoMckFB9WBSu/
	laNMJz3nllqgpuTEyPMR/rTsSUDonoPA7hdcdXftFwnqRcDTbMqFwts=
X-Gm-Gg: AZFdTZdof4lvYU+gH1W95SXQnfrzgKv9MRey/TRf+715y/BBimTZk4RlxgZEEIvCpsw
	2k+tiwNNypFp6csUg+AdVMXVFyStOduxAvSlJGWgshvlTDze1QHIzZ+t482hCk5iyn9DZtUjoYk
	8M8Kx6YLxOTSBjakCa5790bhuhwvBrbYNGupcDc5bFOPEOfsGyv0S4ZdNIY3lEuznrQZAwjuz/o
	hk77lOEGPsFrISgx2nfGuFhiiMlBnDnbf2XUVSzJZo+t7MCZoybFL2+5VvvKiS6rYtLosQmBuKF
	MxB4E1qeKNgl9ol1QhKp/VWdRIdy9YLP4M3Ej5YrOCgrs/kHI5VZRaOPYvJsu7n3xGv1YMdUPlp
	RDXYDHRBX3FeR0XNrIu17TJQGdy7jnlctZNshfxWjXlFuRqdWb/uyhH4nunSbTBOytif6qNmkB7
	tIv/YqH71dCpCIFK6wVOa63Ej+vnSqTDCV0cXvsAhperlsvOv+nkWbHS8mXBMxvYWTNhNyod2Qb
	xNXMs810sd9grxSypGCNQt44qAYOQ+PyL1dJlPGO+AYyot2mzqqkDtJNpNO4XW4uheOEsjz5gU5
	BOUr6o8xLbux10nWCu7jYnON4eeCXL3XbamcC+kycEOyv8LHI1np4T9vsEyFs+5crnemC75pcDR
	E9P9njSEXG3hL3Con2Alig9hDJbY1HClNr0cOoHmqg7Ak2JFB2CidupLvt3xupvOsbsJlFePwUo
	2Fa8T8K7EauAHShgNzijfiaE+ED8UbxZbF4BO7nK9iqXV7hr7f7ydf4l3t7Uw=
X-Received: by 2002:a05:6402:13c3:b0:6d0:81be:a72c with SMTP id 4fb4d7f45d1cf-6d081bea853mr3414504a12.6.1797890149905;
        Mon, 21 Dec 2026 13:55:49 -0800 (PST)
Received: from sohrab-omarchy.taila18b31.ts.net (2a02-a44e-4ae7-1-c0e-6d5a-8ae2-915.fixed6.kpn.net. [2a02:a44e:4ae7:1:c0e:6d5a:8ae2:915])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2f20eaff2sm21704a12.31.2026.12.21.13.55.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:55:48 -0800 (PST)
From: Majid Hajiheidari <majidhhdri@gmail.com>
To: konrad.dybcio@oss.qualcomm.com
Cc: andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	barnabas.czeman@mainlining.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sm6125: Add cluster idle states
Date: Mon, 21 Dec 2026 22:55:47 +0100
Message-ID: <20261221215547.7726-1-majidhhdri@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <5e7407ee-c6ae-455e-8d11-507c29b7b31d@oss.qualcomm.com>
References: <5e7407ee-c6ae-455e-8d11-507c29b7b31d@oss.qualcomm.com>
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

Hi Konrad,

On Mon, 21 Dec 2026 12:08:56 +0100, Konrad Dybcio wrote:
> SM6115 and agatti are an unrelated and misguiding mention,
> they're different SoCs.

Thanks for the review. I'll drop the references to SM6115 and agatti
and remove the testing paragraph from the commit message.

> This is theoretically good, but it's implicit that you tested this
> unless you said otherwise and it doesn't help that you tested on a
> kernel that's much older than linux-next (which is now tracking
> what will be v7.5)

I've also retested on next-20261221 with the Mi A3, confirming both
cluster idle states and successful suspend/resume.

Will send v2.

Thanks,
Majid
