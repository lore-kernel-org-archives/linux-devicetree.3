Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797088052;
	b=McI1a4HR5lWnM1emNI8xN5ABeTpW4XJCIVUOItaS4BHshFhkjJRJu85K70ukM29USpe7
	 1tpk/dRRj8JJ9wfmMkgf0dsHG0roTQAjevOwBevLVQWezx3iQaVivNoyW0yZbXwTRO4Rn
	 UaFAzPsStLOn1zSLGx3x7CuzqnlAiQsyAYCBrflvaED6bH6737Chh6CSMiQQzKQ0MNnzr
	 J1xIhicZIZePAsxQtfMnCwr13oIkFEkAdXsv72QgaESi15EV2QG1e2MvuGAmYKkMR47+R
	 5HNpiLbSNU64l5g1n5Z+CaVeVmo1mATOk4BIN11rhmYjriT0Dl1ku9aVsTI5nlRnUxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GL3k62YaHtXBVO43JcovZPXc8Kj+b3Wc4SSNGN3ULow=;
	b=1hYCdLXA2pdBzXIcKrhS1k1LA2nVxq2FEcAEvmiVvUtlO7oc4xUE/USWNgHCR5APNDK6
	 HqWr5cjuzC8T6TQDtLoNW2LbZjs3NYC3TEKgAeMIT7YEDV46irZWnDZMGYNbJOqn12taU
	 SWSaa65NKy3iGOV5OwKY/tdFaHtJyMfIhZmfL0so6bv2inSkJvPzKtl7W0wiA4VGnfQP3
	 J6Zg3T7Gp+XstoQ8ph5B+CXEX2S8Qoejoie29jcqUu/MiZl8RbC/5/Tpa/p7/7ZOZajvH
	 qApCPNkMUhlAmCNm6Wr/WlmhtajOdWZaZMtUDuMa4hc/BnOJ6o93l0/GYaSBSacmm2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iF3rjOQN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AEF1606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 15:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AEF1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iF3rjOQN
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4d543b6b6so12063917b3.3
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 07:07:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797088051; cv=none;
        d=google.com; s=arc-20260327;
        b=Oq7gB04KTSFsbg4kisGsHEuvaFWX3g8kGZr7UtQEuY7hMyjyJkoRhR02y0B3LEHUHF
         gR5kYNjvluWzxbR6FQzFU3sbI7BVSsmzg/Zb+iPnALrtN1SJPf0CdFcgLF4/phedsu7Q
         Fx9GBmx7Al+nKrA5YEXsr3hCJvpRWzkA75KWcBKYAlcCtJPXv47cPC7U/hkkrSHyFsnc
         5IYLE/1OQP85RbrVjDZl/fuiy/izZ1Gom8SRFf/4XInNOgCi7+y+YHBx09ZjUXlVuOYF
         FQ/yyrqKuaph3c2estXr50k+2QZVqaXhIjrLuMrcSfLLVqc9w3RjS2h5qc4rMmWC2/h6
         fuFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GL3k62YaHtXBVO43JcovZPXc8Kj+b3Wc4SSNGN3ULow=;
        fh=qqZ8Z4EP1VcgwI/gayH17waEiTE8kftLPLe8BaDmGaE=;
        b=GugpKvya+1tsAyeiRe50O40iq8FO43lvIXIhqgy1dfE2i6ii/v8+pwjFoDZtd/0nhL
         15A6SuhLyGLi2Q8uoHVU0Av7rg8XKKIHVcevgtm4wSOv2pWf2F16gYJDTZgufGOjrWnN
         k897Gc/tZNbwXj4EEPLW96tXtvgkSMcy2JIrV/X413U+iqLSbl3ZWPTBtQxahL4XJgt5
         Q13X/XVgZ+9zU8nKHc5YYi7ocWTsEul9ewi96mjHXw9Gc3HlPYyzBOJiHM72bhIWIYJf
         Qa3idZkmxm1+9iyHErQmByWqHqhvMHw1RbbVLmSbchALtKGOWut+onw3OyJPCWA6uKyN
         7zdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088051; x=1797692851; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GL3k62YaHtXBVO43JcovZPXc8Kj+b3Wc4SSNGN3ULow=;
        b=iF3rjOQNuFN/cNCDhCPGjiZ0yYSVp7xXbowPWkjsFoOP7eUmPS5H8vFUk4pqlGPM6H
         t1ZU/x2MDHMDyRcpWZvCEJ4VrronG847vMQywFpmSSpi7KtbvYa+mNDpl8iz6t7ffHt3
         Oh4SDr1eLAzxroEiPZEAT3YgMQvsav97n5KAXup/jej/ctSx8V5YI1v2HgTBFaIRKavO
         WhXO5V27XLuidP+D5gZRJWw86BRQ9Oh0f3c9kZRAPwUhVjc6KyghO2JG03+wbQaQgwe8
         KHpRMa0bxL2b4UiqGSSo5IAWmBx1YmmMOJAfNRhpUhwaZFuD1DJSt3hiGiDd+R3otC3b
         t4/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088051; x=1797692851;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GL3k62YaHtXBVO43JcovZPXc8Kj+b3Wc4SSNGN3ULow=;
        b=gO5cWLrom/2sKI3KQVfpVfghnf2H/RR4ymke9IFJwy0zwfx9q9esLZTCpZpbdM8XDQ
         dh3zsyVF8HdFqylIHsdhbRqWxEiZ0rl6b4Ud2d1LM0Bme45JAb6I7y8J1VeH8UJGvkSM
         A2E7a5soflw92cbitw9GCilFEMZBGWbZFseeXG/rWAQgZlrPcOlWrZB0yWtG74md422c
         Tll1SglLSayA/HfvXhlqBZK1puvfyKutdG6CarJMK+gSQaFNE9og2yCfP2hs1N5RUhA/
         Fe+zAw9qOL5o2EiSfc40L4YGrSW+xWddhcydIhzNOJAlbyHrw6R+PfSINDQMoUVaqN+o
         xOTA==
X-Forwarded-Encrypted: i=1; AL+hErEdseXIqTpPZmlfnQDB3n1u2pfWkNXENGbM2/MfjfV8AmcfN7bgf5JQRgM99r85jaNbIXaTGItasILp@vger.kernel.org
X-Gm-Message-State: AB4q+uE2EgEC35JGezfq9ipS/hZUU8+qHf/GHjF8cN1aippwUDOaafNI
	jKhuk+5mxvjHg0thdMIIvDWElZk3SfQN8pLTuKQaK1lfQkdWXtxE33XNFkXCH/7gTDfUiM1+Z1v
	xiUZpJF7pMYpMj/H6b8VQs0VpnVuNY5g=
X-Gm-Gg: AZFdTZeexUxTDDqatt8Mm4mxdSF7m5kpKj5aEl35wecm09wINkK2oSnkY7KG+wjqgYk
	6pahYtwnljFq2URnEZ6IkRoxUFTl8kDm5qoZNs6kgKCHpIUOdCUR8g2HqoYiLC9cWpIydq2QWji
	3hsmyXBpFWqOGJ6E4DdsoJNohc+EDXSd40TIDdZqQETNlppZFQqx2fOLkxtfFNkQPdnUW+PpK3l
	a+3INWnmjtdViZEBcWzt9Jv1ISdlyhMfvCpWo7JcfuKRjm3ga1PG7vON0loLIpcRI4GHhuKL9uC
	3p+NE1f6gHrC5yuZwMK2EjEz1QQSas+0FJcWoa4nTGh2fXc+DWY6JD6tcDS7MC5vKldX5q4KYpZ
	zbyBM7ZlpkfYBHoOiqXoYymkjvCM2tanVpX8gKmpsZbssLVD5OcArr7f4o6nrqqyIhvJN
X-Received: by 2002:a05:690c:ec3:b0:8b4:d26a:aa7f with SMTP id
 00721157ae682-8b777608818mr2982477b3.34.1797088051327; Sat, 12 Dec 2026
 07:07:31 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-3-83c7d4e04dba@gmail.com> <sashiko-outbox-259186@kernel.org>
 <ae012046-d667-4244-9835-bc44b6979f7c@roeck-us.net>
In-Reply-To: <ae012046-d667-4244-9835-bc44b6979f7c@roeck-us.net>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Sat, 12 Dec 2026 16:07:19 +0100
X-Gm-Features: Aa3M54rIj4zFJaNMp-Dv8mMsayzBuPICdOT8Z20oxwN8FmSYsauwJUi46mJG0S4
Message-ID: <CALcvxfFihKH=JQoeqvJ_0ZS=dqhps-jNngf6KVy3SdhaBqMhMQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] hwmon: Add Maxim MAX17135 temperature sensor driver
To: Guenter Roeck <linux@roeck-us.net>
Cc: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 7:09 PM Guenter Roeck <linux@roeck-us.net> wrote:
> Good point, but it seems to me that should be handled in the regulator
> driver since suspend/resume which sets / clears the bit is implemented
> there.

Agreed. v3 clears the SHUTDOWN bit in the probe function of the
regulator driver. The hwmon driver stays as it is.

Warm regards,

Michiel
