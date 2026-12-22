Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904745;
	b=Kaezgay+EjofkVV54HnTwO3vyyiy5utwx0OInN1Rc+3oGjZ6rk/TFymtXIDKrC5/qAKe
	 0iyzp4jQpimk1quujWaFNMfHXLHToP3Q8dbvZUG704+rhOT2hLNVQRZWusXcjHLcIi1lF
	 MmyJbl09lkCeQIqw5HVuI/+vVx9mn/oXABw+4h7Dj0YM4lF3Ylh/J2ps1o6o31zUeGPar
	 Xjt+sEtjuL3SyfC/FlPQOnn8eTVoO4qJ3gFTovx0fy326zvhhYiy6cs+mLNe+SylhYqq0
	 Cd7u9pqPHDn8McT4aSVUWn2Um6Vxq2SDYGePOJe/+J1P+sBkDTuKZRlEQCH56Z6ssdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R9hinrfGLTIubYSuemmEMiPlb//OvWffYgluPOQAGt0=;
	b=Qsyed2PBsV7F7rld5n0W7N4JPdb5645DS4JGLeF7YHLuOztshWfilwHgZq35ytI3azRR
	 3LUbnsWrHGx82RB3sEWRXqxbMcqQCB7ObeusH1bIthY7ttI6endhw9STNRBSTbG5Ahy/a
	 1nkeCJP3+kcvY+G0tNYcUKPKowEs4wcCA2XvtpGXG/9YXLglz7w1uwo0TpDfh9GAWt9nk
	 QWQZ40yk5tnrEPqMTo0gOVzvD4cXhVBXB0Q2IR0F8T9+4LuO8R3n4BNaWsECCNjagGMzD
	 mCvCudGYnE95jVNAYi1ifUi5U+bOSyX/6XLWhWVP90tvSEatz5CBiZGNnW25IQSVNFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQcd3Dpl;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124DE606A336
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 01:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 124DE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQcd3Dpl
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38adbe81e8dso286139eec.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 17:59:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904744; x=1798509544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R9hinrfGLTIubYSuemmEMiPlb//OvWffYgluPOQAGt0=;
        b=EQcd3DplXCg2dvKmCKgN/Wk8jTMrro3gRMO7fDEgV14B9HLSVsNEYq05kPaBtVw2LG
         4/DD9dbF1jKXhzwZa/kBsMyFdpTyx509cVac41nCL9A4oX17oErW7Nb1g1zVWTmPwZjG
         AFvFJWkY9tdg2RSsy+/TyJQhHaF0mINHl4ZTpD0RqrVHK3w4569e8F9MKeecdaTLvDJM
         Vc44AaF8EOpa1RXrZA5ZR8nlaApRE6Z202SjObcvJD5fFZprbODl3RzgqkNilAbh1s9f
         9Ml2nLe3HY81afZrw40OMJtBXMA91n5ZGknGybj5Ejh0kjI/GP5rp4hSFxg3TQwl/PUA
         X66g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904744; x=1798509544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R9hinrfGLTIubYSuemmEMiPlb//OvWffYgluPOQAGt0=;
        b=sdG07TUs6yEnHyMMwImxVQN0f3+CO+MuXW3j4f3NlOb8ATLTFNFYIJ+VyL6/kyAbBi
         S0via+K+7g88nhdfeQKs52izADuyb2w4H1ARobw1CVOa2kgBj6cHfIfSfEy0QjrEz92M
         XUKz4EwvCXEDqwUEFJHCtfDwoWiyevt3fTK64SLDkwFG36agKj4xUpBHGHMGkaDunBQU
         rGGWx1Y3yLIEZ1VxWPinGUpFt95H/aSDM5eA8eP/q/rVQ1XBE1cmDj3d9ga2NxIfqVzc
         0gqclWBs7H4F+FTMTXNOpVnS1cAAjPlZuL7A6SiOku6BTKgy+igeOsp1NxsKGJH3cyYc
         ShXQ==
X-Forwarded-Encrypted: i=1; AL+hErHJ8AaWiWKe2fIF7rumNTwPVVpHvbqoe5cBAHl8uPTK1zSvBiDy6luzIlsGGV8RnYhv/F4ggcxnCzHR@vger.kernel.org
X-Gm-Message-State: AB4q+uFOfpwx8kpfApEkdpyW6rY3LOKBR7ef6IWO6JFWfRqoD0mVOuy7
	Gtk7bE1tC+fbzYpTQeF0cCgSaHUWq2ccUNG6OLvHkvyOXbMC/M3BS8Uh
X-Gm-Gg: AZFdTZewxxW2+kSxVxnrrAbb9yAn5bvwb4UJSRbAmmin53x4GtDEM+A67jKMll9YEC/
	gA2WYejjqErY6nSBxtEdgsoZL253xJkmZfdaCKzyypwtBH1/xNcmbDef4+9eIOfj5ZReAvTGZ/Y
	wqsYzNgePmpHHYqdgFE3VNAScq/UFGrdvPGnzRBQWdNEPmqGUj+a4lMQTXLGN8e18WtvATr0T0x
	ydgi08UaLICoDrX2noLgseEytCGbf819dcupWF/WRJPvtfi6XX0Qv8wf+CfRbTB+066lGBGMzIe
	x94sqfdJkGKSusBtFGRHpNhMXG8MeWuK74owYMutrXj675+7fqFSpZv7belLzFvHHLhUCQt82nk
	FQnYzat07YCopTiPIQj/RGDITTVFoKkejtyp0SD2a2qkJzU0sPTrXhFgoeiylK40Om+xgVZPmuq
	HoByqlbDBeuIh9V/0sE3LKzdV3F0FQBeZ3xWBNCtc0vsZowVEB2O6fPUw1KLS3oBqQnl3a9O/cX
	Tz1s/5Mg9xoRlhnQcVujZX6S4hRXn8Go7cfLwfYnOUPzHycBPXzwqP+3VFar0ZB5d2uXpoSQHvx
	T90qKnu2x40k1C5HUWiZlVxJZGvIPM9hEPOnHTZ6eag0o+Vw2Po=
X-Received: by 2002:a05:7300:d0e:b0:38a:4b1b:19e with SMTP id 5a478bee46e88-38b27839b8cmr676741eec.24.1797904743910;
        Mon, 21 Dec 2026 17:59:03 -0800 (PST)
Received: from dell-xps ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm30446933eec.13.2026.12.21.17.58.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:59:03 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>
Cc: Fabricio Akio <fabricioakio@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Val Packett <val@packett.cool>,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v5 02/21] iommu/arm-smmu: Add interconnect bandwidth voting support
Date: Mon, 21 Dec 2026 22:58:42 -0300
Message-ID: <20261222015853.1089366-1-fabricioakio@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-smmu_interconnect_addition-v5-2-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-2-4d22c4b85e30@oss.qualcomm.com>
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

On Tue, Dec 01, 2026 at 09:01:32PM +0530, Bibek Kumar Patro wrote:
> @@ -659,6 +699,8 @@ static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
>  	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
>  	.write_sctlr = qcom_adreno_smmu_write_sctlr,
>  	.tlb_sync = qcom_smmu_tlb_sync,
> +	.runtime_resume = qcom_adreno_smmu_runtime_resume,
> +	.runtime_suspend = qcom_adreno_smmu_runtime_suspend,
>  	.context_fault_needs_threaded_irq = true,
>  };

In fc543b428340 as applied, and in next-20261221, these two lines are in
qcom_adreno_smmu_v2_impl, not in qcom_adreno_smmu_500_impl. The hunk's
context is the same in both structs, and git apply of this mail on
fc543b428340^ puts it in the first one (offset 27, the other hunks 33
and 37).

So qcom_smmu_500_impl0_data gets the path in icc_init and
qcom_adreno_smmu_500_impl never votes on it. I have no SMMU-500 board
to test.
