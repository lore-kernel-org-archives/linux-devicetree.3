Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918027;
	b=GjyOXAg4GCfsU5AclKU9USfLeYEyOxGQjGCKqMD9PqpcFMfpEkUENvxyuusIJjI/DWtg
	 Um2I45CtqT/NyAWfBYQMwcgm2Lyh+fMywTIGLnt66DqpKhs3cut/aH2ECDaH6psgooBk8
	 GLDqikrmzbN3R988ZEUN5dLlh9BLZjQeMPAPLYZ7juD18yQ9nikLtFpJJpeK2dk8ugmLL
	 /8oZIEfwF9C018MSWClThIlzaQxIlrnRABC5lQhG9k0/4lzMm4lrQ7Ahh2ycktZQ6OUeZ
	 j2QELFon8Of/kRe93pZ3auLxjupMqIkSAz/WP6cAE69lJCx1+Shj7YgqZTxbOyQZGuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Uymlm27c7/vCneTBN0+MM2lRwbXoNUnzes+M2e6Tqa4=;
	b=cpxQt0XxGLlVpthGDDJNXSFRyyAfhS2XPpBKP83noyuFINXXNJZ8pe3yrS6vbbNxnDYl
	 zhLEm9siXhAt7iN034CyejqZI2Tn3/J1xpJO5aA0xcyU/2v16CYA86dWDw5dNrf4p2QMS
	 QodhuXDx3VjMPjQDfMv6zkt0Jegh2RwOgVPN5HGmuNObXHeelWLg6L0XqF9uZLtuk6vob
	 JRK1uJVkhpu9IfzHHRPbZ/1K9O5JsNYh0dcg6dNSY4v5CyyxWB0m9NpbjWJaNf9x39lMN
	 zIqYzX1WtMQwnKN9HMAszhNF+eIwYBU1q/+ca5HeVdyypOeg6AA/gTkcae6EHfH+sWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JapIedT9;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A0C4606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A0C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JapIedT9
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ccca948203aso1113145a12.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796918026; x=1797522826; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uymlm27c7/vCneTBN0+MM2lRwbXoNUnzes+M2e6Tqa4=;
        b=JapIedT9eu/6y75JOKqA4FcCdxzceLnrf6Ci+5ruff7kgYUklt5dSCJJzZuCs6R4Ty
         /2yrXPad2P3zvTi3FvIT+arqIrZXCr4hEQyioKvqFMtQ63DlYzO+nRjOLgbyH6Tx8Ni1
         v6WTE5/qaL+tt3bDJA+1qfShIeUn75pY7LMbR2ji5WZP5kZJtfn4c/d9syTJaW4x8VoC
         qaOX0hF8205/ErAqxT4JYXAU0kTtFLKRR0hAF/sHEt2T/pMlcLHDpgk3lBzx/9iIbBCA
         52JfobYGokOhNzDpsV/u3c3msMbEP89xrNbb8yMt7jv0F5fJJmZGINSYyDZ3pkVivfVv
         z0Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918026; x=1797522826;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Uymlm27c7/vCneTBN0+MM2lRwbXoNUnzes+M2e6Tqa4=;
        b=dCIzWbYDASJoTnzMPbnYqBeY0j39bYvWbc2GDaN+7vh6WBAVGAEQB5Z1UAiFHz5yJO
         hXPdFir9kKnboe7Sq9x3s58Jb9Dk8dd9ez3D4395idA4eFd0xlGvm7fMt+9VaLZlaGQ9
         xzSNLw4ql0UqvOZWIy5/swPWH2VyP3NfVibctJUbhR/qwX1M3PLBRjycAbg3AbRbESP/
         PnkxnbrdaPmMSM4qN0DCCpElagkAtP1heXhnEzNBsq7e9lZ0U0Ynv8HTja+e2zu/yRk/
         39HdmWQc5NiNU1Nm+JwBiIBKUI8T90Q3U6pX36oY2Czev97CvuwdNYE7JHf1T3j4Jt9w
         AtyQ==
X-Forwarded-Encrypted: i=1; AL+hErGKJwY0o/0WGQYydI5UKm8grTUNYb/pek768U12MSTXSGTee4lrQh2M7ubLWlc1T7jGzEa0hclT/KQ8@vger.kernel.org
X-Gm-Message-State: AB4q+uGVE3O64QSod3v67dtDKcgsraAa65ZAQMEEbaBQDXij7ks021FT
	Q9XOLYnPza/JxsyaYfuB7iuyqUQxcgK3TGTZW+yeCCOpuMfxh7Ipt0USCPSEMl6R3Fw=
X-Gm-Gg: AZFdTZdOxg2v0L4L1WKKW6vs0eI+xfDYQTysp6k5vmlZmhuDDyYcgAS2CMb1sQFDcV9
	Id5R8muANiRXdDIYMD671guReQsgHfOo0H/0jfX2j1UxfHv+nbydzQPzWIFtNAQonMj85IvEHg6
	ABSI///CrIrV/aiE/AJCoyVDVl5v8DHRSaoLWLRa5LnovuduJI4bjl77QZmX5ONpPm74o9yX2X+
	TneA7evoK2c4nKq1LCG2Z1UtwAHMkAKe0AwMkuxhtzMwHcG7zr8bZPEy436dBcF5eDJOGvTQOEX
	srU1JCf6gNlgtKvy/S8D9fMsklChHrSbQ0SCBneN4n1PLprM3Ss+EzgG8mQUb+6ZRd8+jb+ceMK
	mso4qVBnq8g8RySCd0en1G/QroV36FWsQKb2+3t8mE7eGw4kukcTvmfOy7fBtL1C+2P9wmdCuWI
	B9iBLtNZBnESytDT5Lu868ZJGT4Mcg0NdkwKr45iQFpURST1hJ4eKZW+onIed40WiLzj0qWZsk4
	/gbutRLfjxEHhrldqpmx3eYeCxS0nnGB9a8AKZrZ4AB2utQKsAsC7A34rshi0XRLadZZa+WRVnK
	Cs0WJChzrzcpOLKSftttymOUj0POqGE2
X-Received: by 2002:a17:90b:394c:b0:3b7:e593:8b10 with SMTP id 98e67ed59e1d1-3b86f370315mr5954530a91.9.1796918026420;
        Thu, 10 Dec 2026 07:53:46 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:92bb:9c44:398c:65a1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d357b68sm4596480a91.6.2026.12.10.07.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:53:45 -0800 (PST)
Date: Thu, 10 Dec 2026 09:53:43 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Bhargav Joshi <j.bhargav.u@gmail.com>
Cc: "Rob Herring (Arm)" <robh@kernel.org>, devicetree@vger.kernel.org,
	m-chawdhry@ti.com, linux-remoteproc@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, simona.toaca@nxp.com,
	Bjorn Andersson <andersson@kernel.org>,
	linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	Suman Anna <s-anna@ti.com>, daniel.baluta@gmail.com,
	goledhruva@gmail.com
Subject: Re: [PATCH v2] dt-bindings: remoteproc: ti,keystone-rproc: Convert
 to DT schema
Message-ID: <axrLBxGFoF-rYBc6@p14s>
References: <20261029-ti-keystone-rproc-v2-1-7fac1d72f4b3@gmail.com>
 <179449169755.340135.1858110679427620923.robh@kernel.org>
 <CAOWyW_6RNmsF5=-WosGB=dUKRpmwn0pKOLgFzJkYUXQwRODWtQ@mail.gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAOWyW_6RNmsF5=-WosGB=dUKRpmwn0pKOLgFzJkYUXQwRODWtQ@mail.gmail.com>

On Thu, Dec 10, 2026 at 02:12:42AM +0530, Bhargav Joshi wrote:
> On Thu, Nov 12, 2026 at 7:25 PM Rob Herring (Arm) <robh@kernel.org> wrote:
> >
> >
> > On Thu, 29 Oct 2026 04:47:18 +0530, Bhargav Joshi wrote:
> > > Convert TI Keystone DSP remoteproc binding from legacy text format to DT
> > > schema. No functional changes are introduced during conversion.
> > >
> > > Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
> > > ---
> > > Changes in v2:
> > > - Removed unnecessary refferences.
> > > - Rebased to latest mainline.
> > > - Link to v1: https://lore.kernel.org/r/20261006-ti-keystone-rproc-v1-1-41f7f078b44e@gmail.com
> > > ---
> > >  .../bindings/remoteproc/ti,keystone-rproc.txt      | 182 ---------------------
> > >  .../bindings/remoteproc/ti,keystone-rproc.yaml     | 126 ++++++++++++++
> > >  2 files changed, 126 insertions(+), 182 deletions(-)
> > >
> >
> > Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> >
> Hi,
> Gentle ping on this patch, Rob has already reviewed the patch. I just wanted to
> check if this is good to merge.
>

It no longer applies to rproc-next due to this commit:

210278ab8b94 dt-bindings: reset: Convert the ti,syscon-reset binding to DT schema

Please rebase and I'll pick up your patch.
 
> thanks,
> bhargav
