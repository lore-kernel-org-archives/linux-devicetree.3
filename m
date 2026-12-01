Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151448;
	b=oLaS4uq5kvnfM3hiPJS2dUKNMQaBLAiEQxZ1MuJ846diV2zDiOu0nkA4D7Ow9xAUjlg5
	 bcR2YnFGjqJohynXHXur12vxqTBSb0e7cjlgpPNvWZh8xZ0IH/alRHPV9ZpoiqCz9Ofs3
	 aPPODWmSmo7/UlqGKEGRlMHhDliOAGo5xasZZXHQDo85nc0kmnn+QYwlhaGbznl8r8M/q
	 2uwpwTm3tltMCzfC0Lcke/PwBvrYl4F1DsgD7J+Ol+I7Ad5QG0XbvWEWW02UDAXstjcdq
	 8GeeF+GwM9KiGvXQa+yL1cIhrz+IvM1Lx9k7ehMua+eo7lrGjMFhZ1heCJGEWvd9a+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151448;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LVAvARAGp3S/cZb5q2KqheP6bzh0Kj3r7R7yODlnU7Y=;
	b=ZYhdT/3rN3FQ3p2OlfkYP/N0Mt881ITaQ1wSzJvGeXGs+G6lAHoly/FxjfW60kZVMmsJ
	 RxQf+jHjWRzRCJo4PXSQh0vF541dk/A/EYbmRBWbEDzt+zPJS+8z6hMXrTHcHacvMiRLd
	 g4W7EvowrtXagWD8RE9RAWXvoOe7KCVFgFRuDwl23BTLTKsWZZtZ0yZ6vuYgUKDgjqPeq
	 3MBnP7WLQoWaiiYcfBkCVhm72XKbP+Je4GoZ2NH+F9I+9q5ckFEUo6RY2wY8L/ajhXTJY
	 8WuTGL8T0gnStEkD1TXi+uzQF+ovXrl9PhYzsLXkyifX+WlnGGyq3lkkKH3OcMBXecw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwJdAd5v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C17606A31A;
	Tue,  1 Dec 2026 18:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwJdAd5v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8471C1F000C1;
	Tue,  1 Dec 2026 18:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151447;
	bh=LVAvARAGp3S/cZb5q2KqheP6bzh0Kj3r7R7yODlnU7Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AwJdAd5vHpPXb2B/NYbduCHjd8D1WVkqFkzZ2XK0XZc7V9UPnvP2gPnz/OrdFQ86s
	 0gnRY3sxPFCB1Ak33HS7lEhGkvq3Hf4liuwvf1epHvGAVVUaj4vTxEblbMJFTaMmn0
	 DAKA0iGYnHCg85KkN8qtRyRJ90QLuKai32KRL596VoJQInSGrqS4S6SqZw9haNk9bM
	 WZAwc3X0iIvC4op8/7Zz4VQLZFTEbjgh2HlTwSZXpwKTcDgf5thvWEhoekV15Uzadh
	 /djUE951rK6yD1U89EnJgMpvehzcYIjKn1quO5bTKlnrG1q9QZ+rnWWeA8K9ORXz94
	 P8omHbpuWswsA==
Date: Tue, 1 Dec 2026 12:57:21 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Mike Leach <mike.leach@arm.com>,
	Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
	coresight@lists.linaro.org, James Clark <james.clark@linaro.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
	Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>, Leo Yan <leo.yan@arm.com>
Subject: Re: [PATCH 1/4] dt-bindings: arm: coresight-tnoc: Allow
 arm,primecell-periphid
Message-ID: <179615144115.2775228.10745787120219872024.robh@kernel.org>
References: <20261118-fix-tracenoc-probe-v1-0-0298dc5f05ac@oss.qualcomm.com>
 <20261118-fix-tracenoc-probe-v1-1-0298dc5f05ac@oss.qualcomm.com>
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
In-Reply-To: <20261118-fix-tracenoc-probe-v1-1-0298dc5f05ac@oss.qualcomm.com>


On Wed, 18 Nov 2026 15:01:43 +0800, Jie Gan wrote:
> Reference /schemas/arm/primecell.yaml and switch to
> unevaluatedProperties so that the TNOC device accepts the common primecell
> properties, including "arm,primecell-periphid", as the other CoreSight
> devices do.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom,coresight-tnoc.yaml | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

