Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017087;
	b=iz5XsvHTRdlcpI4He3On1c/j+hpvR0L6u2jH5iYleZ3hwkrrRNtS+N+pBsBAU8uDgU1h
	 pFvBnps89tIkRzTUA0oDgBWdr7W11hnz6Gp/ZgzB1iBq8j/Mp22J42P4nHtPpBMGyvuyC
	 738k/zSTlNIjxBc82teKzPq7NvfnnYemtEnef7K5BrDNem/Owg6wD17rApHaNEzwV9qnM
	 /fvqPuQI8X7oDNDuVgrMVm8UV8hqpnZAfIBqJpO1xSoJPO4bDihljqYZHyv+eyBv29qjL
	 +XxH+dKS5pzObZDyAJl639zSDj7Fe4/TjllaFWqVF3HG4y/FpQ8T5VfkFyNzzKsbnFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017087;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k8wtqrujSj6lLbeAHEBJJDZjvdCILuNPLWNZA6Z4heI=;
	b=ci9lZSMuy/+6aLLOZ/YoPXpWJFkrAUtCz4HX0+0fuusbztVR8yyQE7oUbF7iw4K7nCho
	 mjM3NqaB+N/PqNY3TfLvGMsvNWsxHCXpMpzWgu/wPfAXjRdZvnR68H2b7+u8gM0akW8Yw
	 PyoSIxfq7LFuNanV3N1dd2jq7k7pFvLT7fCevwF+58WH65IO2v23bR3vaBVfNrp3Jluj1
	 EjcX+Rm1yOSDzIfCcBHD91ZE/dJYFIVUvV8cqii9fzhpIt0QKFh8ycFOBbIrnXrtuKpEg
	 /XgzO5GIYi5rimoY1Teq27+aKtwJXQ0AZwGj/+tDFLyY9c0ktopKagx8oO7jbMfuwBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+XTMdHj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21074606A333;
	Wed, 23 Dec 2026 09:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+XTMdHj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77F041F000D9;
	Wed, 23 Dec 2026 09:11:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798017086;
	bh=k8wtqrujSj6lLbeAHEBJJDZjvdCILuNPLWNZA6Z4heI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S+XTMdHj30z1ChDY2ucNDEdOUgq3te6G5VPj6qYAHwlleSI8f5oG5XeMUA2ZHVf1i
	 0u9nDPKJnXAY9YFek4C7qkSQkSF+MGhjQjkPjD/53k45ulMGbm1OjoA2KOfPGyNtcp
	 xkDKPBfDKQ3eKTnmDSbBMVf9ca4q5BRKXebakgGNoMKK/a3c5VMOFt0qE/nqpFHKf5
	 NfWTiHRccElOYBdhbjGc+y7r8p1F2Nm6TT5DOGyibUiESvhh7ECxHu6E63XOWFKp/F
	 y7a3KQmvZak+vsocyxFtOJ+c5Bdtk351BayX9mGv6bTq4fWEj9g57LicL6eK7ohlzY
	 8g2bFd+4SnLmA==
Message-ID: <sashiko-outbox-285851@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 9/9] arm64: dts: qcom: glymur: Add dump-table node to
 SRAM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yushan Li" <yushan.li@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-memory_dump-v1-9-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
 <20261223-memory_dump-v1-9-d2c00c463ee4@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 09:11:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: second reg of dump-table-sram unreserved by
  mmio-sram
--

commit 53fa03bfb6d0c180ccdc00d8df79f9cfb14e05bd
Author: Yushan Li <yushan.li@oss.qualcomm.com>

arm64: dts: qcom: glymur: Add dump-table node to SRAM

This commit adds a dump-table-sram child node with two reg entries under
sram@14680000 in glymur.dtsi for the firmware dump table base address and
total size words.

> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/q=
com/glymur.dtsi
> index 2e347c7e8f432..d9efec42fa803 100644
> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
> @@ -8233,6 +8233,13 @@ sram@14680000 {
>  			#address-cells =3D <1>;
>  			#size-cells =3D <1>;
> =20
> +			dump-table-sram@10 {
> +				compatible =3D "qcom,glymur-dump-table",
> +					     "qcom,dump-table-56";
> +				reg =3D <0x10 0x8>,
> +				      <0x734 0x8>;
> +			};

[Severity: Medium]
Does mmio-sram leave the second reg range (<0x734 0x8>) unreserved?

sram@14680000 binds to drivers/misc/sram.c, where sram_reserve_regions()
allocates one block per child and only calls of_address_to_resource() for
index 0.  The second range skips bounds and overlap checks and is added to
sram->pool as free allocatable SRAM.

Any gen_pool consumer allocating from sram@14680000 could overwrite the
dump table size word written by qcom_dump_imem_set(), breaking post-crash
dump collection.  Should sram_reserve_regions() be updated to reserve all
reg entries of each child node?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-memory_dum=
p-v1-0-d2c00c463ee4@oss.qualcomm.com?part=3D9
