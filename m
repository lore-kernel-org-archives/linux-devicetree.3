Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783364;
	b=F/7S6wdxFfehk+9rYhbeLSG+obstArIUMu+8pXYOzgyBO64gdrfQgRLMWto/nRn/+FyY
	 0iLewCHqKMMKbiwS4E0Eqn8HbrYpeIGnq6Z+zNipeWr1wgZghPAEC9vPdMDz8VqFNhmk6
	 o7vQYl9RubYrZDBe+BjjHH264z44be+EhyqI0sF1YSPO9mZ7vr2R6zT6EPKQ8dtbwFGWe
	 zZyR9UpiCPIHJN3Ev2SrjPdb7/HxAewDJrTWQJD89/QMH5Om8CoT1Fa335o4G4Mss1DlG
	 mgz+ur4xMmlkpiak/zLtgRFQCWv45wUIfvsHXb9KMpNIi2NtqPa1TJuCuqzP166yV9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OHZI9J4KqnHa3UGUbjBNeoCmKXSLS+RnRRnv3YixNFs=;
	b=EQa7kSjhQdf/Eohx5NBJQLssibo5oCUzUCjgDI2wYJFALG3dJi24DjX1Yi54H0ZxCN59
	 MME5LVUmumnqsNGC7+X5jCmLiqsid6ZoLkd7OWOJiD71O/a/NI6wKXobauBWUEJ4IB+yt
	 mrZpMmjfDyRciNyYrWXCuQypeVBF233Qc0TMBCiW6HoJ27iMNRSt2KIN5NVL0CMtsHGX4
	 5Ah+v5VGu8iEYUaCIKy1P0ygQGgY0Zybl8DLkdNRkzE0lNAG25JN9eZo5+B4BtGPqULcE
	 KJuy7ab0hmqLJp6dnXRLGNf6XN6+nN0+CkvlGWhMmvwHOre7YkJAKZtIfLVD7zU5wlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bfjo1gtG;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D4C5606A332
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 16:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D4C5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bfjo1gtG
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ebd4ef7f83so500370f8f.2
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 08:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783363; x=1798388163; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OHZI9J4KqnHa3UGUbjBNeoCmKXSLS+RnRRnv3YixNFs=;
        b=bfjo1gtGxOgkJ7/9+xBqt0D4MRM2l3m7+71ZOhfD301/sBAFXkvw7cEkJAfCWrKpiY
         JkKs03C2IC960SmVdk0hVLO48nfKo6m9E5V43bKli2sDPcrino15C7z/dTXEy5XH9U4d
         F9suvk3Iw3akYIbhRq8A0tSmPHIY38jyZNf/VKd98pwEv9HjBwzopxuBQdWIhrggAUvu
         QXEDm785bWo2IsvO6osDGU/zyKB+SD4akxUBD0orQwVAQ1ufE7EvRMajCL5ayM8N+Ike
         wAl/0jBt13kRTBnmQNv0Chb4dYL1YGMGbEIr0pJvw+TQp5ZB+zC9BifXFZU/LEWlGZ57
         VF6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783363; x=1798388163;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OHZI9J4KqnHa3UGUbjBNeoCmKXSLS+RnRRnv3YixNFs=;
        b=Jjs9v22721BLYmbcs+9WgQc3nJRFwWTYXv+0Mg/oZ+TK4Q7arVUppoK9UMKudXNT9z
         VtWOZnF1XKq9PKybfbgaOaPMLH14AahYzgOsq/fDLaKCbFxW3ZnOACg4TzY2SiVO+ETU
         FClJhKyCtDlSpTyPjZ3q5f7FDZ0F1+/igZGw1qgG16caxn2ubAJQ8VDloU3/eg7z4maa
         99vmnnWihwLsmXl97sDROolIdg3+yjOpVBjHOu4zoWcD8J8nfgynMWxIJRkCt9AmSUjT
         CONOBpsTtPXgUPkW7ReZUdebE5cmcBafJiYZ1a/oLnIQqSolq+by0Igz7vPKpJNQ516b
         GObA==
X-Forwarded-Encrypted: i=1; AL+hErHCM1zrBqYVhrbDxjaqyYFWp8AETXAOFdrsgC1B8J8CP4dixxq+p5TNVfRaHA60CE+dYCW/VhTfXA26@vger.kernel.org
X-Gm-Message-State: AB4q+uGAPYH0hFS1/3QCZJcXQIvLXmFrTB2vXTQuDOUObOTxaP4FrBVa
	Unav855lm+0lFbldDkoRTuU/GdY7ltK6n3Dxvv4h92NJRaEoyyTVPXv0
X-Gm-Gg: AZFdTZcF7E3Vr5GM9zxLNkIg9nEGyEP0yaEq3y4RQNbIwlejjiMLDF85Rsf6cs9Q3Eq
	+58Y6ryjovIhETqH2HPvCGf8MVVm/iM8svDII0trfnFS6szdzyThQFtea780bxuijlod2pmF0lM
	0E7CQ6obu1P8jng7YqUg9H6oXpzV9f0TVY4EKtbwbnaL4wkxK+w/uymeymqb6KO5NT5SxI97Cy9
	qFUYiL/iddMcYkxfid9okxWfH1nDIIZB1+Oz4nhGY4EoG+jZAfX7YQDKNGSGRIj9tMfAIvvfuiZ
	ApZ6BsmHCv0H3h2DyLU3A61ESFX5nkxmm+qkrawOBrG38ItrWzm6EVlGVU8F5rSxZ4U+hiLBnSW
	b1hNJjjIL9PIVvOuaLhwZA/eK+lW5g3TBdpxejcJNVKXDoanY2znkHUQSI7KiyqvdMN9h4zcing
	CihvD9725MfAts84UNCvUam7XIVB4iTw8TrsCtUpKdD8RNAwYKvGDA39zDK2mbe4m91LhsXPjH+
	MMnE+RG9FQ9JiPpQYoXBXh/ob96zssFbtcx/ovPiit0dB3qNz/lDip21TMASmUo0AHmO7S2hFdm
	fs6yrcxd31hvDBTxUr5ix35ccLqS+6ytn/s+8kR8ZtZvPR9ee2qz3dXq7So3zEdp1G8xMA5eG2P
	CJgipmPE5pbLJbAXtWdGm0tgZ/gvH0L0208M=
X-Received: by 2002:a05:600c:3e16:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdb2539ea0mr81326775e9.1.1797783362737;
        Sun, 20 Dec 2026 08:16:02 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm4716853f8f.12.2026.12.20.08.16.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:16:02 -0800 (PST)
Message-ID: <d84755a6-9d1f-423b-8bd1-cefaeeef82f2@gmail.com>
Date: Sun, 20 Dec 2026 18:16:01 +0200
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
Subject: Re: [PATCH 0/2] pmdomain: qcom: rpmhpd: Add Camano power domains
To: Aditya Choudhury <mail@inferno0230.in>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550): all providers probe, and UFS,
USB, the BWMONs and the remoteprocs place their votes (visible in
interconnect_summary). The phone boots from UFS,suspends and resumes.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
