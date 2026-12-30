Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627802;
	b=aY0+2VF7QNrhxX7/DmiFItN4a3dU5hHo+D48I4IWTlSyCHC3up9S5PN5hM/6pyjFhYo4
	 BpvaftCgQKPaV+nvc0LG3DhWgowShRTVh8SJrBFAekuGWPkHJN2IgoTsE+Tfbjswil6q2
	 LeDQWe+IcfWcIsSvBUwK2Zdt/O7h6pG95pI7Pf5tYD1A8tXiVQTJz4WyCeEsKVFoDFiDn
	 dr6F603JBk+zoQ82UcFwsCXz/AbS9b6g79eqRxewCNT1nmUq/sZ3taTMkchiIVzVsq6nW
	 AjvkbroSS0C07uAeruE2U5i5k8iXq4MlceaAR4u38IgLoXlDKJJ7LiijsGpGgEpPfYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mBA1iCsZupE/xUo4MzAicHFDqb5iYQkz0HJs5HQ5C74=;
	b=FSaj0Kf/KHJHbFc8yy6BFQzTKdKMcIgEh43HzTa4a4rMOipiVkB/AotDGMWOWY5Oivml
	 s4NmJ13GH6HgejnB4yNeNytuzTgIGXv4oDOYf751WbzDeM8tUmYxsIV85ZH+PGhoeAxAA
	 vyVcwLmVOxprrhscDV6aY09tvlybWg8akOxqF/5dj8E1GaQ0kdn349mnzKMOMaN8wBg4v
	 EAxFRZ9yCkO2NFzYvcmcffWKjNaNZokljb3QHyBhqfrrqFOd7vXjtecHBbr6VG4vb1Adf
	 Ufax5I4dxmAcy0CFUXhl0OIm7X1AoG5gZb3fAslzLIbzjoQYFNWX/vg6FpkWdtvyWbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6CUOz+A;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E48606A682
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E48606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6CUOz+A
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso6318757a12.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:50:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627801; x=1799232601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mBA1iCsZupE/xUo4MzAicHFDqb5iYQkz0HJs5HQ5C74=;
        b=T6CUOz+AeDuMW94yzDH9OAPaOdDcYx9NwqNacWIXYr8/J/91rQFCKK1fqKvlzYYc6p
         74Zxiko8Mwq3eE7rf8MFoDJHYiqJqviMntu7JQodR7bAHvFQsh19NT7bmrzq+olpG6lU
         4GZbt61FHtmr1nQMqvAJkL4100BPzMQP808tROyhcVCiEdpOvHOKoIhm8ge9aa2F6D9O
         B/jW2QICbqbbpRVrbusyCCoUyWFBdkKam+rA6XZ/UNHpd8+AiZWDRD9GQRb+FEnZbWP6
         6VdBy9bFY5ihgbPe1nTINhpoeywS3lJHgfhchemnFFrGGqExmGfaDryiC+okQxTDah1t
         eVJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627801; x=1799232601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mBA1iCsZupE/xUo4MzAicHFDqb5iYQkz0HJs5HQ5C74=;
        b=KEEqYO5PCAOu1wI8vg9thaqzdEDoPhKCKqinZ7+PZ8iKGMJBel2qrSgiDvXLJQopEX
         Ul3relkXCLAPWteuz8KL2R1A5ORlmiKvTLGnCNmR5D/Qwp5Cv+DsRQdQy8kkqzmSiyp8
         Ug4uYJrVK9JROIpQvNae51Nme42sgh2Iw+9LiMrvwiZ2k4u1k5hzMf19v2mz7mxDydtb
         y+oLeTAPeqsL8gLumUeg368UHjtjp5pleVMAydViqQm1LRWJP+7UC+1XHzXxtWoTvrSo
         oD/tO+fFTzFKEsiAEugl6iWJJUv6xAo6Ym7K7Rbs67Dga59bZ3zFIJM06bIzqbM9o1ry
         JFkQ==
X-Forwarded-Encrypted: i=1; AL+hErFROUrFo7Eez5BNKH8veOwSp+5a7F1J6flPIFgBVMfVpd2h5heHMMrkB5s7YqJtArqHdpQZhdAj0IE9@vger.kernel.org
X-Gm-Message-State: AB4q+uG1/ao2UyGLZxpfCotTMf+KXLFLzPplRDpNiBHr7VmvnCz/i7g6
	5f7J0MIO4yvhbojKIHJ70U6LYZVGpZtBKEI61aJCKxe3RqY3HX7Xb4GBSlKHaw==
X-Gm-Gg: AZFdTZcqTSYKkJZloWrdgx5Kxy9VfaPxzaCNMW48oMgD/Qb8X3SDPfzo25e2pB1zwxS
	ckt8xBLXwtNu98xXlEkX7nhfbnEPBB0EtKYqKA+YF1Nf0MXeY3MSEVSDlhrE3QG1ebBaQrkDPTp
	0RRv4J9eQxb9sjB1ITgYSWpaxES9hawI+erJTeFYkbahVJ3MinR2fYhlR0pqzlhPZA8oy2KlGlq
	xWMuf+9IYH1XBhq3PRIxeHygwphFSI6NvPI8AZ5Bat++oLozF19PyNzM4TtiB4ysrYQUYnHsbTA
	qU2gPftXrjKm0std3UXmLNT+Dobl+1FK3gGSdlbb4mBnARkDU8B6oAOnXlFxxJMkIKwvxsaLqOW
	HKX8Ys4MqMf0QyI2W7DT0WH04y6k7g0MtaqJCFAnTPNSfzmBuK8vrQzf7u+v5DY7m3cGsGh5XkM
	IQwMuzc3OmCraTDCSr1MMjejAS0gpLl4I+RLBAnWMUadpUg9mfnZFuGSwLtdfTUKc9WJyKehpI5
	WTpxPOixblHKYc6EASWK55UK6HcOEEFp20K4Xq3Q2prMspW/M+xZpqoSHTS+VYlmTzaKf8wbg6W
	EINKyoBS99Vw5fb2amqHwVUZoMDInnIAzN/eG567qkDBlHuOCFcrHkauhnmwHNEAH9DldKL7Et8
	5tQCEoQ==
X-Received: by 2002:a05:6402:2747:b0:6d5:e968:e11e with SMTP id 4fb4d7f45d1cf-6d5e968e2d1mr8681910a12.16.1798627800791;
        Wed, 30 Dec 2026 02:50:00 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm8832817a12.32.2026.12.30.02.49.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:50:00 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: Re: [PATCH v2 2/2] usb: typec: qcom-pmic-typec: support waking system from USB events
Date: Wed, 30 Dec 2026 15:49:56 +0500
Message-ID: <20261230120000.61001-3-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261229-add_wakeup_support_pmic_typec-v2-2-12278a46ea38@oss.qualcomm.com>
References: <20261229-add_wakeup_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com> <20261229-add_wakeup_support_pmic_typec-v2-2-12278a46ea38@oss.qualcomm.com>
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

On 29/12/2026 10:15, Rakesh Kota wrote:
> Add support for marking the Type-C port as a wakeup source based on
> the new "wakeup-source" DT property, so VBUS and cable attach/detach
> events can wake the system from suspend.

I tested this on a Xiaomi Pad 6 (SM8250, PM8150B) on 7.3.8, with
wakeup-source in the Type-C node and my CC debounce and Hard Reset
fixes underneath.

Plugging or unplugging a charger woke it from s2idle in 8 of 8 tries,
and it charged at 9 V after every plug.

On three of the four unplugs I saw this after the port IRQ thread
ran and before qcom_pmic_typec_port_resume():

  geni_i2c 884000.i2c: error turning SE resources:-13

The FSA4480 is the only device on that bus. Could we defer the
CC and VBUS notifications to TCPM until the port resumes, while
keeping cable changes able to wake the system?
