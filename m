Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839573;
	b=ml9cN/2rClWVx1xNcGq43YxRtGw0O0G/jPbFexzHchBABbRy4HoDcDWHR37pfsjKfHyb
	 MH8Lky84ljS1UwH/tDY+PpFic66VZMOuKJoRGq0hkRdBK/WzuyVNUcu5rqEpcxc+6iktP
	 SqJKf5hZLoRR3XM3sDUPHtkrtb2QKAPbH5qWm9HFrY+CzmaDVXB6RgKWytFYnMFtpBjZr
	 5XRu3sYGA8eiHPeQyY928XuGLNHK/QGw3pYE86o9X5ko/UEsOJb3QBPTEaflq/GZHTB4R
	 Y7nr3Jt8tVea4xAbo9ecAgZH3JJaYtuPx5yDaIRokQGnYabnqQOW6x0pYEyCUzbd/Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839573;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mLhCqqJhpwq3f4K/BMoCciMZKeAzSUgPfg3jfvQpD+A=;
	b=I4CHbgb9sfo78rJPIHDKLJ2TCfIRyU5o15PfDJB7j3v+h20HS2Wzzxlus1XnXxxjzLxg
	 fcgw6uAeDbVKE/xjzdHXXpRpvY3ws0/3b6w83i4K0BD2Pjp9nMYYBX3xhjNkBn7/zUUbe
	 cMdWnoBOx3x67nE4MOBunivhlKWrzwxxHblKjzh3z5mSgcfokejaa48Yux2aTYveJPS/T
	 uoeafBMPjjuDFjZw+LCmIEGV0mTH36TaN346OCUwfrx5oRyDJUzsDap6meuYHoPgfNOp7
	 b3mInIUFJ+CfAka+98wPMObypUjZnXIT0iMEqwTVdSkVFre9VriWsPGKNsXojrg/6Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khpTUkC1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5C760704E6;
	Mon, 21 Dec 2026 07:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khpTUkC1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87C8F1F000DA;
	Mon, 21 Dec 2026 07:52:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839573;
	bh=mLhCqqJhpwq3f4K/BMoCciMZKeAzSUgPfg3jfvQpD+A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=khpTUkC1Gvw+8n/Bt+rngpRcSohOC59HHnRBzeCmLXN0eQPbiGiOhzshQxtotnrHB
	 1I6nu4jZyqjLOXcy/OeyqWUO/uW3myGd0VqZhBt2m+Qip2Bn2X4c/Q+jfN9i2uCei0
	 cNrcdgbKO5ePJ/aDuOS3zVJX0uZRSuFb+OaSU2sdp5lbuhQAh/UrbWUHPVD5OLj6K8
	 SX1XEaW16h2MUzTLn0M3/hXXsTnaMHijrEigTdcgGFXH1hGFBVEFDuK1rQ07zg2Ttt
	 HaYiAVCu+fLGMsaD9SHSHdJk9zPbvjcti+m3WjgIiaYShmV/VCISLEhrTjI8+uos4T
	 +PDAIp/ypfViQ==
Date: Mon, 21 Dec 2026 08:52:50 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Pankaj Patil <pankaj.patil@oss.qualcomm.com>, Bjorn Andersson <andersson@kernel.org>, 
	devicetree@vger.kernel.org, Sibi Sankar <sibi.sankar@oss.qualcomm.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Souradeep Chowdhury <quic_schowdhu@quicinc.com>, Elson Serrao <elson.serrao@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: soc: qcom: eud: Add Glymur EUD
 compatible
Message-ID: <20261221-heretic-silent-cheetah-ab2de5@quoll>
References: <20261215-glymur-eud-support-v2-0-74c7dcad717c@oss.qualcomm.com>
 <20261215-glymur-eud-support-v2-1-74c7dcad717c@oss.qualcomm.com>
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
In-Reply-To: <20261215-glymur-eud-support-v2-1-74c7dcad717c@oss.qualcomm.com>


On Tue, 15 Dec 2026 23:07:46 -0800, Gopikrishna Garmidi wrote:
> Glymur has an Embedded USB Debugger connected to the primary USB high-speed
> UTMI path. Add the qcom,glymur-eud compatible and require eud-path@0 for
> Glymur.
> 
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml | 15 +++++++++++++++
>  1 file changed, 15 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




