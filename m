Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311031;
	b=YpLbswj3IQeP7S3gv0uidiyZtCTOFsD93JHxGglDTGRx999hIqw4gr5UnxpPm3wnsGPH
	 U7Wx7MY9uPm2iuC1Pn5R8tGYtX+a4bvnQhut2JEkrZNXzieLfOxt3aBuso/t3RRNd/q5M
	 fn+vamjhLBngEtWjPvxQEqFHsTi7rs7AR3WrZcULjt0wthhih31jQkzEXVzO+bAT4IvD8
	 BQuG6rMVMD4iFMc3Q6M/DIdHcCm3cFgmvi9Abyx00d0Q0wi7kLub4yccTGSNXdqDp/aKB
	 c/brTItaVGOEade5RipecG9BijyskViLSSk1MOUM4FchIQC6YNsij6V7bJ85t4t/CzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311031;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PxfJFqQkjwD0T97AR1hCKRmsh5LEZ/f6tNyqxXT0F2U=;
	b=VrwHrgO7z20ScvG22z6YMbRf7oJip1Kn6uM00LoqWOQS0pYURPmx8sqbAt+RDEn3bD/f
	 yjUVgYkiGvkVR8aL9e2fe+fEeDqo1d0IfHZ/6JpIONa9rq1mFwupt/NgTpd3csDIZoctE
	 s3XHATdUIG6qC3JLtnBDvhGPmJV24nbQFsz/u881MDoQPnUZ0NCJ+qhdM+DDQ6D/AWaxd
	 hprfGbzkL6k90Dnkr14PboszOgHA4WRhfi/nsXbN8dmMDvlW5iEARS7HbPzK4DdvxKsgT
	 HKrr4HhrQhbOg7ZliCX/Q/lfs37qC02IErs0ChNe4b4BJK3CnB3IGYW4wl8L5P1/oew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDjWAldR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34E3606A322;
	Tue, 15 Dec 2026 05:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDjWAldR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6D061F00936;
	Tue, 15 Dec 2026 05:03:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311031;
	bh=PxfJFqQkjwD0T97AR1hCKRmsh5LEZ/f6tNyqxXT0F2U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PDjWAldRLJ6vfVk9LyEi4nAw7rAMEPO6n3o/1IzxfEXXDopc+Ot3jl4JVaVjglDWO
	 TniiRlHOCdbzNMZD0VYlao+uEMCQyU+mL+bn257n6CkLdfAZeNro1KVLbw1CZUN478
	 es0hEbNnfr65qJbyBVQPO9hdVVrQr0zz5V7VQAclpovoYuqLnlNI+ps8sWCH175Z6n
	 JjZOuJUZk9X2zkcXKcmXhhl6mhUzOSxafLXCSd01v4BSaTzpt0YQPtYHW0s0eKWfwX
	 5HkNXGmyzsBy1dUBdL3n5iYKiMfTl2RtD7GWt5seDaejmaATNHF+Fdf8jo5d792bjb
	 AVd8xiHMspcOw==
Date: Tue, 15 Dec 2026 06:03:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Robert Marko <robimarko@gmail.com>, devicetree@vger.kernel.org, 
	Bartosz Golaszewski <brgl@kernel.org>, Guru Das Srinagesh <linux@gurudas.dev>, 
	Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Praveen Talari <praveen.talari@oss.qualcomm.com>
Subject: Re: [PATCH v3 2/2] dt-bindings: qcom: geni-se-qup: Add compatible
 for Seca SA8787P SoC
Message-ID: <20261215-bright-funky-ammonite-a547ff@quoll>
References: <cover.1796846406.git.yadu.mg@oss.qualcomm.com>
 <e798e364af988b8d3a224fd84b214dd5dc942c2c.1796846406.git.yadu.mg@oss.qualcomm.com>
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
In-Reply-To: <e798e364af988b8d3a224fd84b214dd5dc942c2c.1796846406.git.yadu.mg@oss.qualcomm.com>


On Thu, 10 Dec 2026 01:30:06 +0530, Yadu M G wrote:
> Document the GENI Serial Engine QUP Wrapper Controller on the Qualcomm
> Seca SA8787P SoC, where it is managed by firmware over SCMI and is
> compatible with the SA8255P one. Also document the SA8787P compatibles
> of its serial engine child nodes.
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---
>  .../soc/qcom/qcom,sa8255p-geni-se-qup.yaml    | 20 ++++++++++++++-----
>  1 file changed, 15 insertions(+), 5 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




