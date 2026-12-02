Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246303;
	b=td1mHd2egCu+4q9IaOxeJDIbfDR0dcnCiusAXttZTxwZS3GAQaeUUs/+6rkK2SJGBH+H
	 ucl8JwgCET3Fv7h2d0It8kkYQxlHsZcu5n1DYYZEAQ/c11/1+aeHDFmbwEAdFASo2nUzk
	 YsHB54MgeRNbsFPh1rY8ChNgCRoIkOwcd+VPmZnTXFyEGyMKV18mEClyZ/zLEiJvVis/+
	 RbW2YC2UbUWA1Lsbl/FtTEIhBps/4JnCrdCxPA3IolwFMOLPCoVPiftQWn7zBcDyFpgqw
	 iUbham9Zvbw1cu6UId8JDgsiMQb7s7Przfls32myQQDGZN+xFgJTQVKA/mDyESt+lvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246303;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zSks6uDOYf/j+bGFkHKNkx0UJ0gHTqiToK2u72ZwZrs=;
	b=cSqv4fzBPj+zfuLFFNBrst+Es9LQjGzRIApYXqsvTh0l6db+bS7bMbHErBKlyD/6ir89
	 30LbRNzn2kBzHfR5LYRgH6gCLspzBqykuiDqFekrmJ55o2VZmxYBaZ+XHMykQJCmEsoH/
	 lNVaLV4lq4z3XoqKKL5kw2OMmvclgTJuhHMPkm3hQ6jnMB3jtN1YfdQOBv/W0Rlv+s6Ji
	 v+XwWCWoREt93qz+/OBIiBT39IBXsO5GChZmunzqwyKy8oxlMcxRdfpUJr8dUwuExLqOm
	 hIf/f3JDmWidPBjerXznuY6t6xPMH+AtAL9pKjrOxanoirN8YYoFieZEjlvECYqjKdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJcSrvkk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A8D606A32C;
	Wed,  2 Dec 2026 21:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJcSrvkk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D5671F000C1;
	Wed,  2 Dec 2026 21:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796246303;
	bh=zSks6uDOYf/j+bGFkHKNkx0UJ0gHTqiToK2u72ZwZrs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UJcSrvkkbXmiD0VbefKCSQ++QWXXLmq3UcHwGPArCHeuNvctfMQM4IikBX08NFz5G
	 LfptN/d4qM1VA4wke4SijTXi2Nvnhz3L/XCCGla2trIa/ABGn70RCZmtYC6sSMaxAh
	 LQrmV0aJ8yptJqaubGSOG7g265ZSJvzwN1kfuYBaaOGOD+FJn/CNdDzp2ilX5HUMbl
	 qVfldPbCQSZwa2zmDWdwHtwanMLltPHlrQ5NOVyYOzblkAv/htaN2fNDdB5p7atrTa
	 CjULTpWpLsYs1tU+liyZEi2o4iaCi9GEf3PTkmUCHW46Z7Ohnrpd90HtU8jIJvyQUU
	 sPspJTDCwFUxA==
Date: Wed, 2 Dec 2026 15:18:19 -0600
From: Bjorn Andersson <andersson@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Nickolay Goppen <setotau@mainlining.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Gianluca Boiano <morf3089@gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: firmware: qcom: scm: fix CP_ADSP_SHARED
 VMID value
Message-ID: <axCKWyw7yDGO6iNF@zenbook>
References: <20261124-qcom-adsp-shared-vmid-fixes-v1-0-f1a808dc41a5@mainlining.org>
 <20261124-qcom-adsp-shared-vmid-fixes-v1-1-f1a808dc41a5@mainlining.org>
 <179559535967.14607.13377213266450757103.b4-reply@b4>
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
In-Reply-To: <179559535967.14607.13377213266450757103.b4-reply@b4>

On Wed, Nov 25, 2026 at 09:29:19AM +0100, Krzysztof Kozlowski wrote:
> On 2026-11-24 19:52 +0300, Nickolay Goppen wrote:
> > From: Gianluca Boiano <morf3089@gmail.com>
> > 
> > CP_ADSP_SHARED was taken from downstream AC_VM_ADSP_HEAP_SHARED, which
> > is defined there as decimal 33, i.e. 0x21, not 0x33.
> > 
> > TZ on SDM636 accepts assigning the ADSP heap to 0x21 and rejects 0x33
> > with -EINVAL.
> 
> So not a binding? The value is abstract, just fix firmware... even the
> drivers are not really treating this as DT ABI.
> 

This is not DT ABI, it's a enumeration of firmware/hardware constants.

But it's used both in DeviceTree (qcom,vmids property) and some drivers
and thereby ended up in include/dt-bindings to be reused between the
two.

> Anyway, any ABI break must be explicit in commit msg, better with
> explanation what was actually not working.
> 

Per the commit message this isn't an ABI breakage, but a copy-paste
error in the header file.

Regards,
Bjorn

> 
> 
> Best regards,
> Krzysztof
> 
> -- 
> Krzysztof Kozlowski <krzk@kernel.org>
