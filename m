Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439372;
	b=3qmYIrXb7XdV8phV5LgUcTNFEgZFKK/pcRPaJf+tRHJGZgyOSM9DCG4u4yIpVkKTqEyr
	 YHZDdiXoGgHImeqwJ47vujE7SdcmUbzLxssKQcalItpBXBtCr4/kMfCGVXDt+qbqAn09X
	 6tHIr7MqzgTdh4j1QKD8mRtLpcOpYu4WfEk+nfzCTArQTgJ7nd5J128Hg/pq+dRrWyEvO
	 BcUiRQczWhESdS4WoD9J3jBCnkUu9fwzf0RJJhruWJQUZWKOwO9T3vq57lcDstKV/3CdP
	 v7KFzb79exFS2CMcSiBwN7ujdaFPxCfzCOl6ux2CqKITO8cDkGXcZHdBkGVWNnNkUFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=A3hw76kzN9JdlPTiENQZK61lAjkdSaZ8lEMZcUMTghQ=;
	b=gLi6qnnxGF9X1V0A011aJEc1EQjZyWfckhtVDHNyBtGHIzI8IvnGoLRs456CYRYDJU9w
	 p73VpMTNweUIAoV8LmBaAmVS52U0MJE5l4o49dDPEwzp09DIxuU2p6yeTTxVEILU2up4x
	 NzuM8NwstkqpOe8smZLR7vt4X9GR2IUYtOc5eaB/4tBUWnPFyiUAQP3qs0LVEzm3iHAcB
	 Qsh/38WIibEsV1gHwOziz0CcR8O4tf97/nd/kPlbc58+k6LnWEI/6bJwULUFZcVScWues
	 q2BFDVf5SnpkOacFQd3ezGO/vc4Q7WEVHAeL0m57mjLT2ZP+wytiofz95CJVIjYZvlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TSnVVRkW;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B5D606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5B5D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TSnVVRkW
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b439e37813so1393940a91.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797439371; x=1798044171; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A3hw76kzN9JdlPTiENQZK61lAjkdSaZ8lEMZcUMTghQ=;
        b=TSnVVRkWOBb5C6OC7H34MP/HKSEFzqTJsYvywUOG3Wt5Ri3Jbr1soJSz9WYiv2WqaL
         8NT545LGXKbJaxvTSFFUvMhsNx8b3GaIQvDjuQQ/otuR4wosaIOFq2JAhtnEJ/Q3l5Yn
         jFfR1fsCfvGVg0CqJCNnkzjwhAPjjT2iVMfFwWY0y+YBf7k9satrfX1mYz+19R7LdmMV
         0B8dhQA0guNpRMEqUC3dJuUn8GZiZv4zQiPFg1yd1RXXfHYPhDpyI6kKWiupeK5hd44e
         S4JvqfZK/5pFCDrh6wP2PHfcKW9vbBVSypE2pNuQAAOsEn9zRbuSifT5lyaeBfy7K/lg
         y57A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439371; x=1798044171;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A3hw76kzN9JdlPTiENQZK61lAjkdSaZ8lEMZcUMTghQ=;
        b=PWsRFkstGW9T8vqc9lRlPRoump26JbMZJ4nIPo0IERo/9+AMp/UlaYgbKzQCTxYDLy
         XdiCi4GI9KSi2/AVaIF2jU8BoQOoxkOGu4bMzqZgcA7kUdhNMGhy3mkR1GSCjsO5S2Wt
         cIkUQIN6boI3qLdRbTdXzdB3TZUDzNDZVGyM1Bi99FTV0MrQTLT1MxMtaokuFwKGiNnO
         AlWJBsDYXw3Rts9kaSDlj5RyTDp10uwaiW9eqz1Y+yNkR8VMRM+kmvSk9MQCW6OoWWQR
         YSMXSm+YVPhnZ7POKqmkUTD192Na8M2deJTF9tqchpm5TDC+zrasN2OorsbBoX2OqpY5
         7qVg==
X-Forwarded-Encrypted: i=1; AL+hErGvnqEi0h5gn1/xW/glhArkq/2ULvh+KmGD7QgigzFBbuEGp3kwF7IVJpGcBS2pLeVHvjHLxsZQRo8y@vger.kernel.org
X-Gm-Message-State: AB4q+uGhK0v4zxYV2+A8Kcgc4S1ayLRzrkJlcGKtVOdNIdcD8qrqXNEp
	Gaybfb3yLR2ote9AUX58iiKhMgGgc7lKV+T4ZZheYuAGDalw+M0ivAp5Ry4lNrn4RU0=
X-Gm-Gg: AZFdTZdrn/GMA0D9KnP3XaC2Vl5dnleePDsVPdKmEJMA5fgBguuP9uQU0f4hwnSWJsO
	hA+hU4ok8ENLhC05HZU94KHQWltGsV8s8OrJbUEtBG5jNDIlXUah3Y/XVDl0vM7Ir/VBy/asAgL
	0b4qPRdzJomcOvnuBxGN9OqaDWCqj50H2BaLHSE6KTsFOoI2YtQQvHMIAXJTOURoj5za9/zm4L8
	4ArAmiaQykSxjHogme195K8IwTl/j3Rnqo8xd+8IsDAuh3Wvmf89xHQNgPomZrr/lAdYZQEqEw3
	DdpTd76A7fpsLt5DV/akBG8sAuTMPaRyCZMuipctj6PLYugt3o3wYVU6CH569+RB5R1YmyI+X89
	QifnEewRnNSntsO5M49sQPykOs6G6jk2ePF+LMzYlE3Ad2RiKY4dA7MOv/N3tY5RA44LJEPcChL
	a4Gw+d+9PaFLRrITRRbZaVJi4+4Be+gGCkB0m1J8K8xdFZ6jTqzcapCHO/wlVKdfiOZuEbUmCkh
	xL5IuvWv02MVJ9zOjKwUM5PiUAqkHzdnBtzh4qf/Uil/ElatHcBCO2M56iRSdGiqabXXGZ0/Zk+
	SicqdI9Pu4q7+hkU0qKxlEzRQmvyyjR7BAYegixcnZG8UYjqqUQhTO7i4EvsshV9dRPg9dWskV4
	j
X-Received: by 2002:a17:90b:390e:b0:3b4:f648:c41a with SMTP id 98e67ed59e1d1-3b94603617emr3044083a91.46.1797439370902;
        Wed, 16 Dec 2026 08:42:50 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:b3af:73e7:7c28:beb0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b5ac1sm5535418b3a.42.2026.12.16.08.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:42:50 -0800 (PST)
Date: Wed, 16 Dec 2026 10:42:48 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Ben Levinsky <ben.levinsky@amd.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, michal.simek@amd.com,
	tanmay.shah@amd.com, linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/4] remoteproc: amd_mbv_bram: Add RPMsg support
Message-ID: <ayK_iFlVOtlyLf4P@p14s>
References: <20261203175731.661503-1-ben.levinsky@amd.com>
 <20261203175731.661503-5-ben.levinsky@amd.com>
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
In-Reply-To: <20261203175731.661503-5-ben.levinsky@amd.com>

On Thu, Dec 03, 2026 at 09:57:31AM -0800, Ben Levinsky wrote:
> Add RPMsg support using the mailbox framework for virtqueue
> notifications and reserved memory regions for the vrings and buffer
> pool.  Both are optional, the driver can still be used to only load,
> start and stop the remote processor.
> 
> Received notifications are processed in a work item since the mailbox
> RX callback may run in atomic context and the virtio RPMsg receive path
> takes a mutex.
> 
> The mailbox client API doesn't provide stubs when MAILBOX is not
> enabled, hence the new Kconfig dependency.
> 
> Signed-off-by: Ben Levinsky <ben.levinsky@amd.com>
> ---
>  drivers/remoteproc/Kconfig              |   5 +
>  drivers/remoteproc/amd_mbv_bram_rproc.c | 295 +++++++++++++++++++++++-
>  2 files changed, 299 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/remoteproc/Kconfig b/drivers/remoteproc/Kconfig
> index 70dec8c3fe4e..2d3c51cbcbad 100644
> --- a/drivers/remoteproc/Kconfig
> +++ b/drivers/remoteproc/Kconfig
> @@ -26,10 +26,15 @@ config REMOTEPROC_CDEV
>  config AMD_MBV_BRAM_REMOTEPROC
>  	tristate "AMD MicroBlaze/V BRAM-based remoteproc support"
>  	depends on OF && COMMON_CLK && (GPIOLIB || COMPILE_TEST)
> +	depends on MAILBOX
>  	help
>  	  Say y or m here to support a MicroBlaze/V BRAM-based remote
>  	  processor managed through the remoteproc framework.
>  
> +	  RPMsg communication additionally needs the mailbox controller
> +	  referenced by the mboxes property, such as AMD_PL_MAILBOX, and
> +	  RPMSG_VIRTIO.
> +

Please remove.  

>  	  If unsure, say N.
>  
>  config IMX_REMOTEPROC
> diff --git a/drivers/remoteproc/amd_mbv_bram_rproc.c b/drivers/remoteproc/amd_mbv_bram_rproc.c
> index e4a103cf8455..0b54a6cc3e62 100644
> --- a/drivers/remoteproc/amd_mbv_bram_rproc.c
> +++ b/drivers/remoteproc/amd_mbv_bram_rproc.c
> @@ -15,14 +15,19 @@
>   * Reset is controlled via GPIO connected to Processor System Reset IP.
>   */
>  
> +#include <linux/bitmap.h>
>  #include <linux/clk.h>
>  #include <linux/dma-mapping.h>
>  #include <linux/gpio/consumer.h>
> +#include <linux/mailbox/zynqmp-ipi-message.h>
> +#include <linux/mailbox_client.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
>  #include <linux/of_address.h>
> +#include <linux/of_reserved_mem.h>
>  #include <linux/platform_device.h>
>  #include <linux/remoteproc.h>
> +#include <linux/workqueue.h>
>  
>  #include "remoteproc_internal.h"
>  
> @@ -31,13 +36,266 @@
>   * @dev: device pointer
>   * @reset: GPIO descriptor for reset control (active-low)
>   * @clk: processor clock
> + * @rproc: remote processor instance
> + * @tx_client: mailbox client used for virtqueue kicks
> + * @rx_client: mailbox client used for remote notifications
> + * @tx_chan: transmit mailbox channel
> + * @rx_chan: receive mailbox channel
> + * @notify_msgs: persistent mailbox payload storage indexed by notify ID
> + * @pending_notify_ids: notifications awaiting process-context dispatch
> + * @rx_work: work item that dispatches received virtqueue notifications
>   */
>  struct amd_bram_rproc {
>  	struct device *dev;
>  	struct gpio_desc *reset;
>  	struct clk *clk;
> +	struct rproc *rproc;
> +	struct mbox_client tx_client;
> +	struct mbox_client rx_client;

Any specific reason to use two mbox_client rather than a single one for both
tx_chan and rx_chan?  I don't see one.

I will continue reviewing your work tomorrow.

Thanks,
Mathieu

> +	struct mbox_chan *tx_chan;
> +	struct mbox_chan *rx_chan;
> +	struct zynqmp_ipi_message *notify_msgs[256];
> +	DECLARE_BITMAP(pending_notify_ids, 256);
> +	struct work_struct rx_work;
>  };
>  
> +static void amd_bram_rproc_rx_work(struct work_struct *work)
> +{
> +	struct amd_bram_rproc *priv =
> +		container_of(work, struct amd_bram_rproc, rx_work);
> +	unsigned long notifyid;
> +
> +	for_each_set_bit(notifyid, priv->pending_notify_ids,
> +			 ARRAY_SIZE(priv->notify_msgs)) {
> +		clear_bit(notifyid, priv->pending_notify_ids);
> +		if (rproc_vq_interrupt(priv->rproc, notifyid) == IRQ_NONE)
> +			dev_dbg(priv->dev, "no virtqueue for notifyid %lu\n",
> +				notifyid);
> +	}
> +}
> +
> +static void amd_bram_rproc_rx_callback(struct mbox_client *client, void *msg)
> +{
> +	struct amd_bram_rproc *priv =
> +		container_of(client, struct amd_bram_rproc, rx_client);
> +	struct zynqmp_ipi_message *mb_msg = msg;
> +	size_t offset;
> +	u32 notifyid;
> +
> +	if (!msg) {
> +		dev_warn_ratelimited(priv->dev,
> +				     "received mailbox notification without data\n");
> +		return;
> +	}
> +
> +	/* Each notification is one 32-bit notify ID. */
> +	if (!mb_msg->len || mb_msg->len % sizeof(u32)) {
> +		dev_warn_ratelimited(priv->dev,
> +				     "malformed mailbox notification: %zu bytes\n",
> +				     mb_msg->len);
> +		return;
> +	}
> +
> +	for (offset = 0; offset < mb_msg->len; offset += sizeof(u32)) {
> +		memcpy(&notifyid, &mb_msg->data[offset], sizeof(notifyid));
> +		if (notifyid >= ARRAY_SIZE(priv->notify_msgs)) {
> +			dev_warn_ratelimited(priv->dev, "invalid notify id %u\n",
> +					     notifyid);
> +			continue;
> +		}
> +
> +		set_bit(notifyid, priv->pending_notify_ids);
> +	}
> +
> +	schedule_work(&priv->rx_work);
> +}
> +
> +static void amd_bram_rproc_kick(struct rproc *rproc, int vqid)
> +{
> +	struct amd_bram_rproc *priv = rproc->priv;
> +	struct zynqmp_ipi_message *msg;
> +	int ret;
> +
> +	if (!priv->tx_chan) {
> +		dev_warn_ratelimited(priv->dev,
> +				     "cannot kick vq%d: no TX mailbox\n", vqid);
> +		return;
> +	}
> +
> +	if (vqid < 0 || vqid >= ARRAY_SIZE(priv->notify_msgs)) {
> +		dev_err_ratelimited(priv->dev, "invalid notify id %d\n", vqid);
> +		return;
> +	}
> +
> +	/*
> +	 * The mailbox core queues message pointers. Keep each notification word
> +	 * in persistent storage until the controller reports TX completion.
> +	 */
> +	msg = priv->notify_msgs[vqid];
> +	msg->len = sizeof(u32);
> +	memcpy(msg->data, &vqid, sizeof(u32));
> +	/* Order writes to WC vring mappings before notifying the remote. */
> +	wmb();
> +	ret = mbox_send_message(priv->tx_chan, msg);
> +	if (ret < 0)
> +		dev_err_ratelimited(priv->dev, "failed to kick vq%d: %d\n",
> +				    vqid, ret);
> +}
> +
> +static void amd_bram_rproc_free_mboxes(struct amd_bram_rproc *priv)
> +{
> +	if (priv->rx_chan) {
> +		mbox_free_channel(priv->rx_chan);
> +		priv->rx_chan = NULL;
> +	}
> +	if (priv->tx_chan) {
> +		mbox_free_channel(priv->tx_chan);
> +		priv->tx_chan = NULL;
> +	}
> +}
> +
> +static int amd_bram_rproc_request_mboxes(struct amd_bram_rproc *priv)
> +{
> +	int ret;
> +
> +	/* Without mailboxes the driver supports load, start, and stop only. */
> +	if (!of_property_present(priv->dev->of_node, "mboxes"))
> +		return 0;
> +
> +	priv->tx_chan = mbox_request_channel_byname(&priv->tx_client, "tx");
> +	if (IS_ERR(priv->tx_chan)) {
> +		ret = PTR_ERR(priv->tx_chan);
> +		priv->tx_chan = NULL;
> +		return dev_err_probe(priv->dev, ret,
> +				     "failed to request tx mailbox\n");
> +	}
> +
> +	priv->rx_chan = mbox_request_channel_byname(&priv->rx_client, "rx");
> +	if (IS_ERR(priv->rx_chan)) {
> +		ret = PTR_ERR(priv->rx_chan);
> +		priv->rx_chan = NULL;
> +		mbox_free_channel(priv->tx_chan);
> +		priv->tx_chan = NULL;
> +		return dev_err_probe(priv->dev, ret,
> +				     "failed to request rx mailbox\n");
> +	}
> +
> +	return 0;
> +}
> +
> +static void amd_bram_rproc_release_mboxes(void *data)
> +{
> +	struct amd_bram_rproc *priv = data;
> +
> +	/*
> +	 * Free the channels before cancelling the receive work. RX channel
> +	 * shutdown disables the controller interrupt synchronously, so no
> +	 * notification can queue the work again once it has been cancelled.
> +	 */
> +	amd_bram_rproc_free_mboxes(priv);
> +	cancel_work_sync(&priv->rx_work);
> +}
> +
> +static int amd_bram_rproc_reserved_mem_count(struct amd_bram_rproc *priv)
> +{
> +	struct device_node *np = priv->dev->of_node;
> +
> +	if (!of_property_present(np, "memory-region"))
> +		return 0;
> +
> +	return of_reserved_mem_region_count(np);
> +}
> +
> +static int amd_bram_rproc_get_reserved_mem(struct amd_bram_rproc *priv, int i,
> +					   const char **name,
> +					   struct resource *res)
> +{
> +	struct device_node *np = priv->dev->of_node;
> +	int ret;
> +
> +	ret = of_property_read_string_index(np, "memory-region-names", i, name);
> +	if (ret)
> +		return dev_err_probe(priv->dev, ret,
> +				     "failed to read memory-region name %d\n", i);
> +
> +	ret = of_reserved_mem_region_to_resource(np, i, res);
> +	if (ret)
> +		return dev_err_probe(priv->dev, ret,
> +				     "failed to parse memory-region %d\n", i);
> +
> +	/* The remote uses the physical address as device address. */
> +	if (res->end > U32_MAX)
> +		return dev_err_probe(priv->dev, -EINVAL,
> +				     "memory-region %d %pR is above 4 GiB\n",
> +				     i, res);
> +
> +	return 0;
> +}
> +
> +/* Validate all regions so that nothing is registered if one is invalid. */
> +static int amd_bram_rproc_check_reserved_mem(struct amd_bram_rproc *priv)
> +{
> +	struct resource res;
> +	const char *name;
> +	int count;
> +	int ret;
> +	int i;
> +
> +	count = amd_bram_rproc_reserved_mem_count(priv);
> +	if (count < 0)
> +		return count;
> +
> +	for (i = 0; i < count; i++) {
> +		ret = amd_bram_rproc_get_reserved_mem(priv, i, &name, &res);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +static int amd_bram_rproc_add_reserved_mem(struct rproc *rproc)
> +{
> +	struct amd_bram_rproc *priv = rproc->priv;
> +	struct rproc_mem_entry *mem;
> +	int count;
> +	int ret;
> +	int i;
> +
> +	count = amd_bram_rproc_reserved_mem_count(priv);
> +	if (count < 0)
> +		return count;
> +
> +	for (i = 0; i < count; i++) {
> +		struct resource res;
> +		const char *name;
> +
> +		ret = amd_bram_rproc_get_reserved_mem(priv, i, &name, &res);
> +		if (ret)
> +			return ret;
> +
> +		if (!strcmp(name, "vdev0buffer"))
> +			mem = rproc_of_resm_mem_entry_init(priv->dev, i,
> +							   resource_size(&res),
> +							   res.start, name);
> +		else
> +			mem = rproc_mem_entry_init(priv->dev, NULL,
> +						   (dma_addr_t)res.start,
> +						   resource_size(&res), res.start,
> +						   rproc_mem_entry_ioremap_wc,
> +						   rproc_mem_entry_iounmap,
> +						   "%s", name);
> +		if (!mem)
> +			return -ENOMEM;
> +
> +		rproc_add_carveout(rproc, mem);
> +		rproc_coredump_add_segment(rproc, res.start, resource_size(&res));
> +		dev_dbg(priv->dev, "reserved memory carveout %pR\n", &res);
> +	}
> +
> +	return 0;
> +}
> +
>  static int amd_bram_rproc_prepare(struct rproc *rproc)
>  {
>  	struct amd_bram_rproc *priv = rproc->priv;
> @@ -68,6 +326,10 @@ static int amd_bram_rproc_prepare(struct rproc *rproc)
>  		return ret;
>  	}
>  
> +	ret = amd_bram_rproc_check_reserved_mem(priv);
> +	if (ret)
> +		return ret;
> +
>  	mem = rproc_mem_entry_init(priv->dev, NULL, (dma_addr_t)res.start,
>  				   resource_size(&res), da,
>  				   rproc_mem_entry_ioremap_wc,
> @@ -79,7 +341,7 @@ static int amd_bram_rproc_prepare(struct rproc *rproc)
>  	rproc_add_carveout(rproc, mem);
>  	rproc_coredump_add_segment(rproc, da, resource_size(&res));
>  
> -	return 0;
> +	return amd_bram_rproc_add_reserved_mem(rproc);
>  }
>  
>  static int amd_bram_rproc_start(struct rproc *rproc)
> @@ -116,6 +378,9 @@ static int amd_bram_rproc_stop(struct rproc *rproc)
>  		dev_err(priv->dev, "failed to assert reset: %d\n", ret);
>  		return ret;
>  	}
> +	cancel_work_sync(&priv->rx_work);
> +	bitmap_zero(priv->pending_notify_ids,
> +		    ARRAY_SIZE(priv->notify_msgs));
>  
>  	/* Disable clock after asserting reset */
>  	clk_disable_unprepare(priv->clk);
> @@ -139,6 +404,8 @@ static const struct rproc_ops amd_bram_rproc_ops = {
>  	.sanity_check	= rproc_elf_sanity_check,
>  	.get_boot_addr	= rproc_elf_get_boot_addr,
>  	.parse_fw	= amd_bram_rproc_parse_fw,
> +	.find_loaded_rsc_table = rproc_elf_find_loaded_rsc_table,
> +	.kick		= amd_bram_rproc_kick,
>  };
>  
>  static int amd_bram_rproc_probe(struct platform_device *pdev)
> @@ -148,6 +415,7 @@ static int amd_bram_rproc_probe(struct platform_device *pdev)
>  	const char *fw_name = NULL;
>  	struct rproc *rproc;
>  	int ret;
> +	int i;
>  
>  	ret = rproc_of_parse_firmware(dev, 0, &fw_name);
>  	if (ret < 0 && ret != -EINVAL)
> @@ -161,6 +429,8 @@ static int amd_bram_rproc_probe(struct platform_device *pdev)
>  
>  	priv = rproc->priv;
>  	priv->dev = dev;
> +	priv->rproc = rproc;
> +	INIT_WORK(&priv->rx_work, amd_bram_rproc_rx_work);
>  
>  	/* Get the processor clock */
>  	priv->clk = devm_clk_get(dev, NULL);
> @@ -178,6 +448,29 @@ static int amd_bram_rproc_probe(struct platform_device *pdev)
>  		return dev_err_probe(dev, PTR_ERR(priv->reset),
>  				     "failed to get reset gpio\n");
>  
> +	priv->tx_client.dev = dev;
> +	priv->tx_client.tx_block = false;
> +	priv->tx_client.knows_txdone = false;
> +	priv->rx_client.dev = dev;
> +	priv->rx_client.rx_callback = amd_bram_rproc_rx_callback;
> +	for (i = 0; i < ARRAY_SIZE(priv->notify_msgs); i++) {
> +		priv->notify_msgs[i] =
> +			devm_kzalloc(dev, struct_size(priv->notify_msgs[i],
> +						      data, sizeof(u32)),
> +				     GFP_KERNEL);
> +		if (!priv->notify_msgs[i])
> +			return -ENOMEM;
> +	}
> +
> +	ret = amd_bram_rproc_request_mboxes(priv);
> +	if (ret)
> +		return ret;
> +
> +	/* Registered before the rproc, so it runs after the rproc is stopped. */
> +	ret = devm_add_action_or_reset(dev, amd_bram_rproc_release_mboxes, priv);
> +	if (ret)
> +		return ret;
> +
>  	rproc->auto_boot = false;
>  
>  	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(64));
> -- 
> 2.34.1
> 
