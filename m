Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167819;
	b=Db+cD7p/uwLPCZj7qXt3xPvB7nlFCJVf2kP6t93qMuN+zZdITMW9jIC5LKyTo4OWl0Jy
	 EGInoYZ4eV5ESq1DPWwpN6IrMAwVrg7rgm/oee+gsX3lWLGCU24PzYYRnUnhFFdfTLY6L
	 oQGz+xrDGFHbhlCtqmPW6vc9IKKShoSr/ExLdR1rdO4wXGnqyyyq+VqSZ9CYALZlIK3BL
	 0k1lUQiWDdD210ZvjyxvReyL5tugrn9nKIN89LMXxyPD5Dpjv1ZvKAM8Wmedu/VxuKSGF
	 vmQvzZW3v3Oo6vJ3eXacfc3Z9eNUUdIZ1USHUcWQzm16KwlEbN5gzspvmHDJgJJ5/QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ngB1rCfknLzf6E5Z/89QVhkjDJgF3cPIeHnKcPHPFiM=;
	b=p6qiQ5UT9Ioew4xFyYcu/eETvSuYxKAVBtaGPUzBslQEgKsWObCWGBDItPg8Oagrj2bA
	 vDt3BjqbUJAkxo1PHzH/gsMxNMpg+9+me48Fv5RJhNR9lM73HzboD40+I2db/xvLmN9Pv
	 7oCLB7e3Vof5Ega9YoRzODpCoPhFjyeFzYuQRyNkHyQwYId7wKGx7+jUaTtNTk6EuSEgy
	 3A3TFj6kW4ZHsWWUgmkHMHFcXwoMo2CYHtDT+5A6MaUCyT0jyszYxtG8qy6KoGQiVaz0L
	 kaJsnJ0qRnI3h/0EymsGh7DMxlMraV+aIgMgpymOLm2zN8KR0avw12l2psK1SpMGXag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLvzbMMI;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A90606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 03:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86A90606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLvzbMMI
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a2761c69fbso6008731c88.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 19:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167819; x=1798772619; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ngB1rCfknLzf6E5Z/89QVhkjDJgF3cPIeHnKcPHPFiM=;
        b=oLvzbMMIQN85VpsB6YHC5z6oeeFEWMH66ZIAZtcR4fS0OsaYnl1eZi+5pLx3/4AnNi
         NdAaCgR2FWKDF45LmKmnS0uZaCdL1vuaokWXzMGA9furUGXIeZD1nWR8swif6zBDkgIB
         0WM3/WkQGQBv+uw6bpYEGw8DLWhNXoUsmBsFHGMgPiGsuqmxoXWRurPvAqGY3y98FmRq
         KFus/uJGQMKSjTOUalQdfQORTiaWOuv3MHYpgwlrTK2C3/lTBdaiVZbKQNvN/4Fa18B7
         hi6mfIcdPY5PRoUdc1PdKVoK1JF0z/Ee/UI/0ddngL+XdoSnCwQbi63w4U4SvnVnrjGf
         UaBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167819; x=1798772619;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ngB1rCfknLzf6E5Z/89QVhkjDJgF3cPIeHnKcPHPFiM=;
        b=yvg95Xzr0LEwuV6syBVLU+o1t8G1SG1ahUIi66JMr8JJ2sn3IFlws7235S5hGqjM+b
         PTFVM9oQ6iOOfgdVw5FY1mMyP//oOnNPynyTiHWTZjv3YwFcQqxYMuspNN3Pda4MOxkc
         jc50RFQeID7D7MZtUh/0QsC82lN9c3Yo7J3R0wEhw3Qhz5x6v3PLHcmCYgz4Bx1pY450
         msTck+1nB8u+erQHQ/SKErysz1i/ZZX14ydmUqsKHyf67Mx21fyhvO1MVx5wVubhiNgg
         6UxL19ZJYx7aSHBtmyMLPAGpoxIS/JkL+gnSuP7CB4zj8RiglpaamqxiwHyfZ1sDg16v
         nF0g==
X-Forwarded-Encrypted: i=1; AL+hErGpjpZlca1jCEDzrzhRpzkLZl5s7fslZ7m9SxC8Al/2HDqpXq9w6xDsL2ye1QmTsysCchBd15lmYwCm@vger.kernel.org
X-Gm-Message-State: AB4q+uFqR3kqdL0dMMzuso00xpXA1gj4MVo7lyseuz8KyTQ+CU9dKJtk
	HLNyAHbuWC4Hprw++xwL7pKnye7Slmxj0DTG2lgs3WTF2qHqFr7duFMN
X-Gm-Gg: AZFdTZc3hgWNHBt4uAdvpt4YKvjRhHmOp0CjJ+XOBWdUbKq14Nr6jaRmFoikEOdSaJ1
	edyLkeNN9+UKe94M/rkgFvVK9V0mNdEtCR9DBg5nQpkd+LKDwDmsaP7F/aH/OsmzAsadQ11lgcZ
	fX6Nt/2h30NvtVLxdVpOwCskvicQRr4tLrAylfPBlkpV+vi6IpdlVI1QHBVC4g6oapZLRLAp99s
	c5Tj38WWeI16ORsshOzTlyTK0l6+RIO5UElK5VOCGjqRfKlyUG7A+vAl5wKIUxHCiMX2ZEV8qG8
	H4WeaMUHA2BBlvrO1U7W43MAfyWdw1/oxbqi9lVQgWSOS8pZatL5cqWOnsksXblGZpIpjzvRaI/
	E+hbVwGMtI5VuMc9mtSX5KbZU8lpboTDFs2jlfiOy/76zaHZEk8Ittc0sEpyVcYlx1XqOnKr0RY
	qwbGkXfaaWl8GRQPyYbDVTHicz95k2bF+re9ajt5s2JNtShKhYI9CReqnGb5TKgUPw8AdwOW+VE
	TE7qywerYOZd79iQTslVZYfYbQnBpL0cSTtu9mFrPFr2E9O/wuEodalYa40W5lZF8gz9CYY2X74
	TOMdNDxCpQwFTaX3MHO+dMhSe0+vRPnT+YAkU05rpNF+2/T9lzbHal5dXVOhNe0lkNIgEh2Fito
	Q7Gyx78jejLVyBKQ=
X-Received: by 2002:a05:7023:a56:10b0:1c6:e976:ed8e with SMTP id a92af1059eb24-1c9b7132dd1mr9504149c88.13.1798167818549;
        Thu, 24 Dec 2026 19:03:38 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm44500362c88.2.2026.12.24.19.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:03:38 -0800 (PST)
Date: Thu, 24 Dec 2026 19:03:35 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: emcp@enser.io
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	"Jason A. Donenfeld" <Jason@zx2c4.com>, Matthias Schiffer <matthias.schiffer@ew.tq-group.com>, 
	Vincent Huang <vincent.huang@tw.synaptics.com>, Abel Vesa <abelvesa@kernel.org>, 
	Casey Connolly <casey.connolly@linaro.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Roman Vivchar <rva333@protonmail.com>, linux-input@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: input: syna,rmi4: Allow wakeup-source
Message-ID: <ay3dAJzdUfa4_BuZ@google.com>
References: <20261224-b4-rmi4-wakeup-v2-0-a8e05f66d2ff@enser.io>
 <20261224-b4-rmi4-wakeup-v2-1-a8e05f66d2ff@enser.io>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224-b4-rmi4-wakeup-v2-1-a8e05f66d2ff@enser.io>

On Thu, Dec 24, 2026 at 03:22:23AM +0000, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
> 
> An RMI4 touch controller can wake a sleeping system: while its supplies
> stay on, the controller keeps sensing in its low-power mode and asserts
> the attention interrupt when the screen is touched. Whether that wakes
> the system depends on the board, which has to route the interrupt to a
> wakeup-capable input and be able to keep the supplies on.
> 
> Allow the common wakeup-source property to describe such boards.
> 
> Signed-off-by: Erik Peterson <emcp@enser.io>

Applied, thank you.

-- 
Dmitry
