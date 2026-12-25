Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798178098;
	b=3CsIOs1BA7+yRm7KC5YmpES0ExrgcgAaRSC+gIjhWLUPznsqSDf/ilynX+/Ju8p/WAMm
	 nEO5tVaTiPKtMCniOCkbAZPcriveeiPB68gKUFi+nczvWT+Ln5gK3MU/t8iDgBtJV202K
	 +cwwPN+oQ7RYanoj/ikJenyp1gbMLHG4Chr3AU1kLnuxUneR3/18ExZQpiO4p5ZIegxW2
	 9Skigsn60TLeXPIRy3a5dF4jibJr5v8RnBsbOeANE7IglXVKaTb3uS4JYIBtqm7hJJRg8
	 m0fpeIpUcRcAzfn+lzYJoC0tIXUzuKUk/yGn5Fl21ybF17AZhT2yJWoi1eIltJHZWpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178098;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YJXDXV4ZL/gAVt+qYZb2WpGthjZQMX36OQdM2jGg+Zs=;
	b=q0ulKmbz0KYIUtMfEd2BZj8rDWsyFBtpezJHWRM6euMqUrwgGB3pI8Ps1v1TOeWf4xbv
	 BK1bjV9RfhTUGGOImgjKn598Ki2MPi013UTJac+3LF1IHF4lq/4+Otxnug3HRhKBxOzS7
	 Y2l59vzXED8m+9jS4kPQ7gMckWBhby2VNKiBHrNzYzlhf4QCAFXJZ7WmTLB8Qc7Bgnacm
	 aVrat/ZxuhUpPL9IwyRHYKRhBTdOJDDc8Stle3JwRn+8ztlk6WI27ZkZps6tBLNYh4F84
	 r7ZwX4LvnNQKB8P98gsjiCSKOwvGK93OOwS/xDLl4+AvcBAAfT/YM5oH8HR6aDnwPzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MpWbTxcV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3156606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 05:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MpWbTxcV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C345A1F000D9;
	Fri, 25 Dec 2026 05:54:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798178097;
	bh=YJXDXV4ZL/gAVt+qYZb2WpGthjZQMX36OQdM2jGg+Zs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MpWbTxcVcYLadmT0CCiteQyY2DNzMuLgBH8a6yFjcf3A7GT6tPlSOFr49uvvljoHq
	 m6Vcuc30eaEnw2LA0iuoVEPDaGHALu5FY5doewDvKWzxUSp3nRwVRn4P4W2fV8Ox0i
	 6CUUGZaqpel7DDgW0lNykWcoGjT1W5ROtDTlXCDbV0AGlXugqVM614KMRoRxtj9fBs
	 6e3fCrgXkYAEkXU5tv0AkcqGXE+QhML2HP2yP22w2w5T0KAQGzrwVowNnz5od3nFuw
	 UmXgz6itaJsH92y4Z2eVj+Td/puWf/KmAs8lyh+ejj0o0hY+FW+2Ky/Do8vap9HY1P
	 Yb18JkRhqCFBA==
Message-ID: <sashiko-outbox-287937@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/5] spi: dw-g2: Add support for indirect read and
 write for spi-mem transfers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prakriti Sharma" <Prakriti.Sharma@synopsys.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225045916.410247-4-prakriti@synopsys.com>
References: <20261225045916.410247-1-prakriti@synopsys.com>
 <20261225045916.410247-4-prakriti@synopsys.com>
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
Date: Fri, 25 Dec 2026 05:54:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] spi: dw-g2: duplicated cleanup sequence in
  dw_spi_g2_indirect_write()
--

commit 2d0d37170356785a194fe76a76a18c3115002ebf
Author: Prakriti Sharma <Prakriti.Sharma@synopsys.com>

spi: dw-g2: Add support for indirect read and write for spi-mem transfers

This patch adds FIFO indirect read and write paths to handle spi-mem data
transfers on the DesignWare SPI G2 controller.

> diff --git a/drivers/spi/spi-dw-g2-core.c b/drivers/spi/spi-dw-g2-core.c
> index a0adbc99f362c..68b8276564659 100644
> --- a/drivers/spi/spi-dw-g2-core.c
> +++ b/drivers/spi/spi-dw-g2-core.c

[ ... ]

> @@ -733,6 +805,295 @@ static int dw_spi_g2_reg_op(struct dw_spi_g2 *dws, =
const struct spi_mem_op *op)

[ ... ]

> +static int dw_spi_g2_indirect_write(struct dw_spi_g2 *dws,
> +				    const struct spi_mem_op *op)
> +{

[ ... ]

> +	ret =3D dw_spi_g2_xfer_fifo(dws, tx_buf + prefill, tx_total - prefill,
> +				  NULL, 0);
> +	if (ret) {
> +		dev_err(dws->dev,
> +			"indirect_write: xfer_fifo failed: %d\n", ret);
> +		dw_spi_g2_transfer_end(dws);
> +		dw_spi_g2_controller_reset(dws);
> +		kfree(tx_buf);
> +		return ret;
> +	}
> +
> +	dw_spi_g2_transfer_end(dws);
> +	dw_spi_g2_controller_reset(dws);
> +
> +	kfree(tx_buf);
> +	return ret;
> +}

[Severity: Low]
Can the duplicated teardown inside the if (ret) branch be dropped?  Only
the dev_err() call differs from the cleanup path that immediately follows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225045916.4102=
47-1-prakriti@synopsys.com?part=3D3
