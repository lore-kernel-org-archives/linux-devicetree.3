Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817382;
	b=tr4mujnceBYbe0mwysHIjXNO6tZlNwOfPpXgi+LLwd9uMKCDP9kZ9RkogNd4+OKOI9lf
	 HVOSD4bwzA8kYCzschgCFl+Uk6FhrbR/N8/ZKP0sgmhOzqM3CSnXqrXF3jvW/lQqnhsLH
	 C75TuA9eZU+yNual0gVhqXZftyqufBa3pK1a/5ksdHkCMpkVtRLUtCgnxo3MCO0hG15p2
	 XDvvGaRIh8yvgeNgpQ+BcvVXPBb13MXV+u5PZeUboF63LMp4JaRkTWZnaiCtVezShAbTh
	 81kpDzRIHAFBdpVjGRRvdWcfEAFXYJKSPDBZmfid7xr+pjtyEOJB8uG+OREwncw4eYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817382;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TYt3BVBetUWUPzt2DMLpK9iPZG7i9AzAT5swZbRAS+I=;
	b=d610UybHeva2VBTpW0ntkcLe7b2j7DCt13B+CqPFjkgLla/XWSDL70tCCL9EcLYYcgZM
	 ZhOcW2L+Cqdp/KhbWqD0N34YjzR1T0zP6H5TxW8O+HSA86XrXs5y4HNXt9bmZffgASn0N
	 az7l8t7iaZTgh/czaQZc8Z5IaIRy4hqTBZ0y+16/F8VlvlDnHq3GYLyPcJolQpkRgLVfG
	 E4vhdteO42EpMCWTDLrfApIBNJXGcTd7JfBiMX6IHu8wQN/9q5XhYO+h2BvT9N555L2H4
	 F6tS7pBdTG69l3qy6zI6zLrt88JS2Tk30h1wjCsVS1PEbuonouBIUxItAsCOkwnIOWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=slzP31q6;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A955606A31D;
	Wed,  9 Dec 2026 11:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A955606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=slzP31q6
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5CBCF1476;
	Wed,  9 Dec 2026 03:56:17 -0800 (PST)
Received: from [10.57.34.15] (unknown [10.57.34.15])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id BF3653F632;
	Wed,  9 Dec 2026 03:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796817380; bh=cpasRKFeWs0mm9FJNLB352y7nxKbBXT3FLB+HlUxqcI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=slzP31q6rNRGh7T3GrRJOuzgCfUJIo/JxTZj9+Najzh+9k5NZwS77KsGBnuj6gbjM
	 w/uMCymli7xuXCoYfA0vAJrdlQCuH4ohDbKe/vnBcv2q/tSV7fLf0wHsLkuQtMDjw7
	 Ts9P/Rmy4Xz3GB/GJtSmYFPfqfJ6gvweRufmIyD4=
Message-ID: <083fd329-a9f4-4ec5-8528-d0f1566e782e@arm.com>
Date: Wed, 9 Dec 2026 11:56:15 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] Add coresight nodes for the QCOM Eliza SoC
Content-Language: en-GB
To: Jie Gan <jie.gan@oss.qualcomm.com>, Mike Leach <mike.leach@arm.com>,
 James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
 Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
 Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261209-add-coresight-nodes-for-eliza-v3-0-27c6c426b49f@oss.qualcomm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261209-add-coresight-nodes-for-eliza-v3-0-27c6c426b49f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 09/12/2026 01:44, Jie Gan wrote:
> Add DT nodes to enable
> ETE/TPDM/TPDA/CTI/Funnel/STM/Replicator/ETF/ETR/dummy_source/dummy_sink/CTCU
> devices on QCOM Eliza Soc.
> 
> dt-binding dependency for fixing the probe issue of the TraceNoC device.
> https://lore.kernel.org/all/20261118-fix-tracenoc-probe-v1-0-0298dc5f05ac@oss.qualcomm.com/
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>

For the series:

Acked-by: Suzuki K Poulose <suzuki.poulose@arm.com>

Please feel free to pull it through the Qcom SOC tree

Suzuki
