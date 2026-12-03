Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339222;
	b=UZ2m9MBOGL/0tFi2Mo0iNH+seb3Q9PnEP3seMrEz/OV3iRIguJVSyo5++fLgExsXeai9
	 me4jjnzOp8tWdBjifhc/iOp/BlHexQf7BSZI3Ubk/EGmuC5KrSpMVaOfA+2V4iZPHYBwJ
	 Xv7fryv6g3/AJlnM/5mAxw04uMFpPWN9lmnq0P8ZCh2819P/IZiU+4S9dkhb24yd6Kic4
	 KqAPl4LaOHmUR6od5spSfaclgQBoPsnryERdY3YcpuaONNJ9kaTkNE2NBVjHuJg7CJxet
	 2EnPby+s3rQQoyTtgeGGXQ11ci1aZvckJudZmir0fQXL7oJgpfr1Yvvu57q3CcjaE8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HLRPRsg5LfaHH23qYklqBWofeTdO7ppexaXUy1tyuno=;
	b=ujTKboZ4WXgFAUw3rndNlTxtwyRewJhxHK8gefpMdqPi8/QEj4Q8r9LXQKtrjN+QESsk
	 rYt1FQtrHORS1CeLZ61NfLfpd0AfexqKoRzCzjtpfKf90OTMkdEJmbohQlEfvmf1XEeu0
	 3rsK/6VsYGl99GV95C89cqwqyG8zVRyG/eB9UYil+3nrgIQ/2g03ubhWR4bdSJk+tVV4l
	 a8iNTrTCiTCLpxjaFj9E10CFUwvIQTMIb8zjcUqqiPs/+QjLhUV11NZmo/nFhsS0bDRX4
	 sDC+bzdCVnVEA4G0d0mLy1tBClspYFgdAVf9opGb9VE0H4xdDTlb/wWAR1hremZtk9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+7KqqIr;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB876606A688
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 23:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB876606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+7KqqIr
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so1847415e9.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 15:07:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796339220; x=1796944020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HLRPRsg5LfaHH23qYklqBWofeTdO7ppexaXUy1tyuno=;
        b=r+7KqqIrP+VZAAQp0bdZPrTAZpdfV8SvRPTD5ONDZkIU+noORo7Y4HZRzxhtkgowFg
         R9mC1f73WCRvlJOHei0Osb2RbmC7JmCsaVxlldjenowZrgvDLMTmICsubY+dz9yxbNGk
         vPiULOFWnIyhY1vC3g656MZsc6sKnHWSfkdNcIQw1mLTLJFMvyJDmDGDbXcUgUgNwF4G
         fX+VwgT84ZPkzQAdlLWclXo7EaFH5TrL4NPBRrrHvT7owemAwSV4rHEkjMWvnkgvGuxY
         RoLXDdU4Jd6CYhc+MOZkeAVmwuoJg9Re0SvSrsi28iWT1SQ5ShrXScdzj6Z7gGWR6hEe
         rKMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796339220; x=1796944020;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HLRPRsg5LfaHH23qYklqBWofeTdO7ppexaXUy1tyuno=;
        b=K++Lcn9Jg1HG0xyJqYnCpkvtSzpa5byTjcnhSg81KZKC49CZhy3CxjpV5WThfRssQm
         edelPxfXorcchgreT7itjoF6t1n6pTAsof31JiCcuP930Fk8aWt3qseGIFDZmqPUrY01
         UsiU+S9yaPF2xlCdeg5BDd9eqDHSNyW4a1g8BEX9pwCV60SMyvZYfVKwwtvCIlpHPmup
         ixiIm/KTz3BYORT5NjGPA6j5nZXSphXnjqpvOY46HSQglZdalzuii6watt/TQEQnqm+S
         O+c69v6DrsRYGHcx3CypnH36O4mqY/MmFk5X/uB9fpakniWRMD8y/thajQE44Lt3lBRd
         BK7g==
X-Forwarded-Encrypted: i=1; AL+hErHKmo3cyC8ZDcp3slZOc4Vm8WtypDx9QfG0SRtdxjjGUi51jJjjzlhDbEvTTyXmbfnn1HFuiSWqAQD0@vger.kernel.org
X-Gm-Message-State: APuU4Z+sWoRVWXX2JdgEOZzIxExz2cgGDwdwe2n8AU3uMLh8y4mi9hzy
	DrkJpRQ/VT5hw4kIhNdktkixcwNAfkVFYJdkbwcTy+L75M6lUJXPbz2r
X-Gm-Gg: AZFdTZdc1adPd5t1S/ovn0/z+K5m3oBNI7MiekKRj0iYsSRqSozq68pQe9T7LBt+M5z
	u+mA5o7hnJQLJ76hw/c9kY90I7kxPmm2w6Ejaukg47C2UOQv9svTey3kQybD6eq3VGdXqnrXK0F
	iVbxMuYqNXGNdipIkZyWm7/H3vGYghxq+VIznredJRUvXUCuF1v3LlWg62mvtrNdjQx+Tix0BJk
	NDxa2r8doa8QcTq7CSiFSlVEFC4dPaU0xPookzKAzFceTTBYHNcyWXt1wGWtsAFyoZIaNTxOA5W
	XwNl438NyJgzw+MDCrHxiGlY737Z5QvqWG0U5UAbE5BLxJABp8DlJwIPTcz3/nScSV/iyhmAU4s
	XGJuCpEcWZU/VVQbu2L0wZEGlAhCY9RWVg3ZCmIRgxa+UTJjhY1LMSXjX571E37pFD2JR3nCgYa
	dA/y6GHQk7tFKcYUb5YGdq5Muo15Plru4lHkCnWmKPXV4/90MdPPZ5uGCRA0CpShpQ/BnTSlRpr
	HvMZPJt5lpHYC44gR1ZTTOXFs8kd4AICrdTAY43xerAg5zEGyDw9Z6ZEd4jaRuhE7/OC3rHg/Ta
	liQkvD4KSu9NuhLYc1+aLviIi7DnvLfTIRONYB5smspRXOxOMLSz1QdIbSZXnoVtrLNJvt52HRM
	=
X-Received: by 2002:a05:600c:a02:b0:4bb:76d6:1f5d with SMTP id 5b1f17b1804b1-4bbeb6ec6a7mr2721915e9.2.1796339220170;
        Thu, 03 Dec 2026 15:07:00 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fc7sm1882851f8f.57.2026.12.03.15.06.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:06:59 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to mdss_mdp
Date: Fri,  4 Dec 2026 02:06:57 +0300
Message-ID: <20261203230657.484573-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179633666754.709212.4451234231315578019.b4-ty@b4>
References: <20261128235912.978710-1-vlwwwwww@gmail.com> <179633666754.709212.4451234231315578019.b4-ty@b4>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 04:24:30PM -0600, Bjorn Andersson wrote:
> Applied, thanks!
>
> [1/1] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to mdss_mdp
>       commit: 4b8b733f3b2d999cd5f90d817c11f33725796a8a

Hi Bjorn,

Please drop this commit for now -- Stephan raised a valid concern
earlier in this thread.

I re-tested on SM-A300F without mdp0-mem and couldn't reproduce the
underruns, so the original issue was most likely fixed by another change
we made around the same time. Looking at other msm89xx platforms, none
of them wire up a single consumer on its own either.

As Stephan pointed out, adding just mdp0-mem without the remaining
consumers and sync_state() doesn't help and only complicates DT ABI, so
it makes sense to hold off on this until full interconnect support is
ready for msm8916.

Sorry for the noise!

Thanks,
Vladimir
