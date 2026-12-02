Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183073;
	b=jatQkjq6k9e3Ga1HrhIUQyTPdRM8p5F8bYlqIGV/6L2CX641Bk9wwN+eIZri+K/o2thT
	 3kE7LknlE97yaEkJY1rfV1yXps9PDFRFidqDpkhAxNRuq4QDSdtYekhRkHSmmQTw0ZVDw
	 LnMSFEJL/4kN/Hd/jqd/NH68KhmXPqd/rF2fEkrAFK1CF5mxcNkRcyec23TMMwefelP8M
	 QjOXoJFOrnq2KcsKJFDWbO9YVV4s4z0o2jHKtuvcsk+uw0p3b38h7zRVRxIUlOS8DYZDi
	 bRyZn8tkPYlt1Kjt3QLsXc+vr10bcknwTLAzi6h1lU58Wxm6Q2zha7Pg4iCOatmDiFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5LStjpRdlsUQZ9fdHHXgSvA78Z770WF0LDZ37+oQGm0=;
	b=tkuw2QfxnBt7B087nFIvPU6weo0UM38XobC8YF2GC7FlGpY9fXvLWm0iZwIxM/wXrZgM
	 3HKVXRKBKktuWd4cVeB4azGkXcK5rjaBhlqffcXaaBD4ZWT64wDXGU2N6NoSQ7S9HzbDH
	 XhOE8Gggs0sZb7DkjloZ5/Z9KfABq5cDj0lu1r2ENqgruy6YVXB3owDVmNJ3T8Bkqo7PG
	 PAConnjwfRN/3bZq2UdKzkkNXrTEeqzRJO3shXjqTP5jPEGQkdO1Wy8LId431KMmeMd7l
	 t3uecstWiRN7XwJtc4XPhXTbo5hWOAluWd9pJKrrj9C1Q5iiXFJ2rMFuMVzfPG+5HlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYYlAY0e;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8535F606A327
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 03:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8535F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYYlAY0e
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b10d24345dso114595217b3.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 19:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796183072; x=1796787872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5LStjpRdlsUQZ9fdHHXgSvA78Z770WF0LDZ37+oQGm0=;
        b=RYYlAY0e0L/Rqnf7ntoA/+/uU8hmDaw5OjKdtpyBrXsNs6bteCNWTOzsfRWJEx9Ly8
         dfbFy8lGUrs951dWtzISN7BxahQ/3kdzqnv7tiSXs30N3NPywWXcv0bpdSOCbx1MFkGF
         onbfWeqUFf5hADvlwqsAl7vnVNKyfcHTUnRc4elyZEm/6pac/0/WCJ2riZb9/YBTz35e
         Md0V32xSqgJ9JI/knvjz0drZ/tpYZ2NXipqZAhMETDGnF2+1i+Vi+wbvI+re4IyELpyP
         zA3xKtnIcPEGzF5GMg8mkRBOIG6hzH0QD+6N+0ex3LAynQXKxKfCQZOPHtHsr4kv7/cB
         ujNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183072; x=1796787872;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5LStjpRdlsUQZ9fdHHXgSvA78Z770WF0LDZ37+oQGm0=;
        b=xpDEHtBdhKG9ALB6oBognna9iLdYCMNFCkM5MfZIfMLqsX2bfO/VixExeLhadqy4D7
         LOq/GfsD1ClEXb+kT0L/mf0MScUy7CHHp3T5fdiJwL7Tp0Y/8g53NmZdtjsx0gi//CpO
         Ukqs2aFC/C4cG/b84ggNdvu7kemcUR3EkD9ASC9aNeE4FVzZThV5SUrGDKcPn/EN+kC5
         aiAsyRN3eDRZl86xub4UP+STn7qFJm2sOL1KNJe85yx3FshXRrt3KK+9NFq4+MIf2WQD
         DWNCYnSWlaScjFeQztohJGHeeOjZhtTt0ZqEBVyLd0CflLzlXLOgtiPZRCNSalAeQCVc
         B3cQ==
X-Forwarded-Encrypted: i=1; AL+hErF1VYiPcjrZNxsJZKCEH03uY0Q1igsOzSo/C8aQjfNmGnK2ydMqW6eDwHj0c2mNvi91S+9gpjXAtBUA@vger.kernel.org
X-Gm-Message-State: APuU4Z/S3NHV0kNCjPR/zaUOV1YARr5Xh1xl/DPSnrFxSpnZD2T6afC8
	3EbORFVyxMV0zjQffkzq+mu1xzjyHHUfsF4CwPvvpBNZFy5vKOFUluYKfctrhQpAmHtY+Q==
X-Gm-Gg: AZFdTZfEdMDYRiw1TGn0JbDXC3/37lu6yEeYhSs+KCaxUf4yZeRMs2cFHigOMQ7Ni5y
	iRcRvpiBDfm8rqe3vkcnDZnYr05Lme5IFEnkDLdFRnhuX6oSumU760KAjeLQdc4rsiXlI9HIN8H
	oaopDG87atL56uOPNlaFkC+111xQ5T6za+W7QFiP0BvtKx90rjlKbWUiMVE2quTXXWwcYCyJMvb
	7lJwhM8JAanXcwRx+2ax6ih6cHTAyURUHd5wndRI4RhUU0fYmB/u7qbBEpiIjd0MN4iUoC3puj4
	TEzvWOHB8ZkQzpTM7QFiqBCSWqdb9fW5fVCSA8JuJ+hIdsBZU+mDnSQa89CjldRs6ND/Ob8n7AW
	yWs4FcHMpZZNuOgx48m9XGWohwr4XDxAohZevNN7E9fPG5VVGg/55YY2DA+P6mlYYvyfNRA4UeR
	4QSztRkEVJmPxeGIEAKzTHuCCt8YBDIhaE/F9OfS2nLk7yYsTAgTig/S8csZlQ8HxrlUMhgBlB0
	fRdJmmqIm/gfXA+gDzubZ7fFi6l2hi6qpVL6c7y+X+OnadEpAR4xAixaGn5DoY36qVF2fNlT4QC
	e3AEYDL29EAyjxPp3FSCw+KgrrrJqOMnZUOAWxZiOXR8hGJXjvgKZhaO9lSieuV7nqtTh8DxOUK
	yz6iEbNiK6hWKcIEDKwME4N9+sq/SYwn2wEO3Wd6ZUXDyNC3A
X-Received: by 2002:a05:690c:3010:b0:8b4:f787:a170 with SMTP id 00721157ae682-8b52044088dmr187629237b3.13.1796183072545;
        Tue, 01 Dec 2026 19:44:32 -0800 (PST)
Received: from zeppelin-x.sky (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202fb08csm149614867b3.24.2026.12.01.19.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:44:31 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Pragnesh Papaniya <pragnesh.papaniya@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org,
	cristian.marussi@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	sibi.sankar@oss.qualcomm.com,
	myungjoo.ham@samsung.com,
	kyungmin.park@samsung.com,
	cw00.choi@samsung.com,
	digetx@gmail.com,
	thierry.reding@kernel.org,
	jonathanh@nvidia.com,
	andersson@kernel.org,
	konradybcio@kernel.org,
	rajendra.nayak@oss.qualcomm.com,
	pankaj.patil@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	amir.vajid@oss.qualcomm.com,
	ramakrishna.gottimukkula@oss.qualcomm.com,
	jia.yang@oss.qualcomm.com
Subject: Re: [PATCH RFC 00/10] firmware: arm_scmi: vendors: Qualcomm Generic Vendor Extensions
Date: Tue,  1 Dec 2026 22:42:54 -0500
Message-ID: <20261202034358.38384-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260724-rfc_v8_scmi_memlat-v1-0-cb732bcff1f4@oss.qualcomm.com>
References: <20260724-rfc_v8_scmi_memlat-v1-0-cb732bcff1f4@oss.qualcomm.com>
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

Hi Pragnesh,

A data point from a Microsoft Surface Laptop 7 15" (X1E-80-100, 64 GB),
on a 7.3.6 kernel that carries this series (SCMI_QCOM_MEMLAT_DEVFREQ=y)
with the stock x1e80100-microsoft-romulus15 device tree.

Without the protocol@80 node under /firmware/scmi the memlat devices do
not exist and memory bandwidth is capped near 50 GB/s. Adding only

	protocol@80 {
		reg = <0x80>;
	};

gives (STREAM-style test, 3 x 2 GiB arrays, huge pages, GB/s):

	threads   read, without   read, with   triad, without   triad, with
	   4          50.5          107.4          41.0            68.8
	   6          48.6          116.5          39.4            72.2
	  12          48.4          112.5          39.1            69.7

One observation that may be useful: without memlat the DDR clock is not
the limit. icc-bwmon already votes the top step under load, and pinning
the DDR through the qcom_aoss debugfs file shows read bandwidth of 17.3,
25.7, 32.3 and 50.4 GB/s at 768, 1555, 2092 and 4224 MHz, the last equal
to the unpinned result. With memlat the "ddr" devfreq device reads
4224 MHz in both cases, while "llcc" goes from 466 to 1066 MHz and
"ddr-qos" from 1 to 100 under load. So on this board the missing part is
LLCC and/or DDR_QOS scaling.

Others have reported, in the Omarchy tracker (omacom/omarchy issue
18254), a reset under GPU load and a black screen on a warm reboot into a
kernel without the node (GMU HFI_H2F_MSG_GX_BW_PERF_VOTE timeouts) on a
Yoga Slim 7x. I have not seen either yet and am now running the node
daily.

Is the node expected to go into the x1e80100 board files with this
series, and is the warm-reboot behaviour known?

Assisted-by: Claude Fable 5.2

Thanks,
Felipe
